Code.require_file("job_query.exs", __DIR__)
require Logger
Logger.configure(level: :error)

defmodule HarnessOperations do
  alias LLMAgent.{
    Tool.Adapter.ScopedFile,
    Tool.Dispatcher,
    Tool.Policy,
    ToolQuery,
    Tools.Discovery,
    Tools.ConfigJSON
  }

  # Local authority is fixed by the host. Never infer permission from an Ad.
  @policy %Policy{
    allow: [
      %{coordinate: "resource.fs.file", kinds: [:query], actions: ["read"]},
      %{
        coordinate: "function.config.json",
        kinds: [:compute],
        actions: ~w(inventory compare conflicts)
      },
      %{coordinate: "resource.harness.entries", kinds: [:query], actions: ["audit"]},
      %{coordinate: "resource.harness.jobs", kinds: [:query], actions: ~w(list status results)}
    ]
  }

  def main([base, verb | encoded]) do
    # The local test build can predate the host-authenticated dispatcher.
    Code.compiler_options(ignore_module_conflict: true)
    Code.require_file("lib/llmagent/tool/dispatcher.ex", base)
    args = Enum.map(encoded, &Base.decode16!(&1, case: :mixed))

    {opts, targets, invalid} =
      OptionParser.parse(args,
        strict: [json: :boolean, goal: :string, provider: :string, require: :keep]
      )

    if invalid != [], do: fail("invalid option", opts)

    {action, targets} =
      case {verb, targets} do
        {"act", [action | [_ | _] = rest]} -> {action, rest}
        {"act", _} -> fail("expected act ACTION TARGET", opts)
        _ -> {nil, targets}
      end

    if targets == ["comn"] do
      inspect_comn(verb, opts)
    else
      discover(base, verb, action, targets, opts)
    end
  end

  # Comn callbacks describe implementation capabilities. Only a registered
  # ToolAd and the local host policy can make one executable here.
  defp inspect_comn(verb, opts) do
    if verb in ["choices", "act"], do: fail("Comn inventory is descriptive only", opts)
    Comn.Discovery.discover()

    rows =
      for module <- Enum.sort(Comn.Discovery.all()),
          row = Comn.Discovery.lookup(module),
          is_nil(opts[:provider]) or opts[:provider] == inspect(module),
          String.contains?(
            String.downcase(Jason.encode!(row)),
            String.downcase(opts[:goal] || "")
          ) do
        fields = if verb == "recon", do: row, else: Map.take(row, [:look, :type])
        Map.merge(fields, %{module: inspect(module), blocked: ["descriptive only"]})
      end

    cond do
      opts[:json] ->
        IO.puts(Jason.encode!(rows))

      rows == [] ->
        IO.puts("No matching modules")

      true ->
        for row <- rows do
          IO.puts("#{row.module}  #{row.look}  [descriptive only]")

          if verb == "recon",
            do: IO.puts(Jason.encode!(Map.take(row, [:recon, :choices]), pretty: true))
        end
    end
  end

  defp discover(base, verb, action, targets, opts) do
    LLMAgent.Tool.Bindings.init_registry()
    LLMAgent.Tool.Kinds.init_registry()
    {:ok, _} = Discovery.start_link(consume_announcements: false)
    if match?(["job:" <> _], targets), do: HarnessJobQuery.load_scheduler(base)
    {ads, context} = context(targets, opts)
    for ad <- ads, do: :ok = Discovery.register(ad)
    {:ok, ranked} = Discovery.find_all(ToolQuery.new(%{coordinate: "*", action: action}))
    exact = Enum.any?(ranked, &Map.has_key?(&1.operational.actions, opts[:goal]))

    candidates =
      for ad <- ranked,
          is_nil(opts[:provider]) or ad.id == opts[:provider],
          {name, spec} <- ad.operational.actions,
          is_nil(action) or name == action,
          if(exact, do: name == opts[:goal], else: goal?(ad, name, opts[:goal])),
          do: {ad, name, describe(ad, name, spec, context, opts)}

    eligible = Enum.filter(candidates, fn {_, _, row} -> row.blocked == [] end)

    case {verb, eligible} do
      {"act", []} -> fail(reasons(candidates), opts)
      {"act", [{ad, name, _} | _]} -> execute(ad, name, context, opts)
      {"choices", []} -> fail(reasons(candidates), opts)
      {"choices", _} -> render(eligible, verb, opts)
      _ -> render(candidates, verb, opts)
    end
  end

  defp files(root) do
    if root == "/", do: [], else: ScopedFile.ads(root)
  end

  defp context([], _) do
    Application.put_env(:LLMAgent, :file_root, Path.dirname(__DIR__))
    :ok = LLMAgent.Tools.Builtins.register_all()
    {[ConfigJSON.ad(), HarnessEntries.ad(), HarnessJobQuery.ad()], :catalog}
  end

  defp context(["entries"], _), do: {[HarnessEntries.ad()], :entries}
  defp context(["jobs"], _), do: {[HarnessJobQuery.ad()], :jobs}

  defp context(["job:" <> id], opts) do
    unless Regex.match?(~r/\A[0-9a-f]{24}\z/, id) and
             File.dir?(Path.join([Path.dirname(__DIR__), "state/jobs", id])),
           do: fail("unknown job", opts)

    dir = Path.join([Path.dirname(__DIR__), "state/jobs", id])
    event = HarnessJobQuery.inspect_job(dir, id) || fail("no valid checkpoint", opts)
    {[HarnessJobQuery.ad()], {:job, id, dir, event}}
  end

  defp context(paths, opts) when length(paths) in [1, 2] do
    documents =
      Enum.map(paths, fn path ->
        path = Path.expand(path)

        with {:ok, %{type: :regular, size: size}} when size <= 1_048_576 <- File.lstat(path),
             {:ok, bytes} <- File.read(path),
             true <- byte_size(bytes) <= 1_048_576 and String.valid?(bytes) do
          {path, bytes}
        else
          _ -> fail("expected readable regular UTF-8 files up to 1 MiB", opts)
        end
      end)

    root = Path.dirname(elem(hd(documents), 0))
    Application.put_env(:LLMAgent, :file_root, root)
    {[ConfigJSON.ad()] ++ if(length(paths) == 1, do: files(root), else: []), {:files, documents}}
  end

  defp context(_, opts), do: fail("expected entries, jobs, job:ID or one or two files", opts)

  defp goal?(_, _, nil), do: true

  defp goal?(ad, name, text) do
    Enum.any?([name, ad.coordinate | Enum.map(ad.affordance.declared, & &1.intent)], fn field ->
      String.contains?(String.downcase(field), String.downcase(text))
    end)
  end

  defp describe(ad, name, spec, context, opts) do
    kind =
      spec[:kind] ||
        case ad.kinds do
          [only] -> only
          _ -> :unknown
        end

    effect = ad.constraint.blast_radius[name]
    repeat = ad.constraint.idempotency[name]

    guarantees =
      Enum.reject([effect, repeat, ad.constraint[:revision]], &(&1 in [nil, :unknown]))
      |> Enum.map(&to_string/1)

    missing = Enum.uniq(Keyword.get_values(opts, :require)) -- guarantees

    allowed = Policy.decide(@policy, ad, kind, name) == :ok
    approval = Policy.requires_approval?(@policy, ad, kind, name)

    blocked =
      cond do
        not allowed -> ["denied by local policy"]
        approval -> ["approval required"]
        true -> unmet(context, name, spec)
      end

    %{
      resource: resource(context),
      authority: %{scope: "local-user", allowed: allowed, requires_approval: approval},
      provider: ad.id,
      coordinate: ad.coordinate,
      action: name,
      kind: kind,
      contract: spec,
      version: ad.operational[:version],
      guarantees: guarantees,
      effect: effect,
      idempotency: repeat,
      intent: ad.affordance.declared,
      source: ad.provenance.source,
      blocked: blocked ++ Enum.map(missing, &("missing guarantee " <> &1))
    }
  end

  defp resource(:catalog), do: nil

  defp resource({:files, docs}),
    do:
      Enum.map(docs, fn {_, bytes} ->
        %{bytes: byte_size(bytes), revision: ScopedFile.revision(bytes)}
      end)

  defp resource({:job, id, _, event}) do
    event
    |> Map.take(~w(schedule plan evidence))
    |> Map.merge(%{id: id, checkpoint: event["state"], observed_unix_ms: event["time"]})
  end

  defp resource(other), do: other

  defp unmet(:catalog, _, _), do: ["target required"]
  defp unmet(:entries, _, _), do: []
  defp unmet(:jobs, "list", _), do: []
  defp unmet(:jobs, _, _), do: ["job ID required"]
  defp unmet({:job, _, _, _}, "list", _), do: ["requires jobs collection"]

  defp unmet({:job, _, dir, event}, "results", _) do
    case HarnessJobQuery.report(dir, event) do
      {:ok, _} -> []
      {:error, message} -> [message]
    end
  end

  defp unmet({:job, _, _, _}, "status", _), do: []
  defp unmet({:files, _}, "read", _), do: []

  defp unmet({:files, docs}, _, spec) do
    cond do
      map_size(spec.inputs) != length(docs) ->
        ["requires #{map_size(spec.inputs)} document(s)"]

      Enum.any?(docs, fn {_, bytes} -> byte_size(bytes) > spec.max_bytes_per_document end) ->
        ["document too large"]

      true ->
        for {_, bytes} <- docs,
            {:error, reason} <- [ConfigJSON.validate_document(bytes)],
            do: to_string(reason)
    end
  end

  defp arguments({:files, [{path, bytes}]}, "read"),
    do: %{"path" => Path.basename(path), "expected_revision" => ScopedFile.revision(bytes)}

  defp arguments({:files, [{_, doc}]}, _), do: %{"document" => doc}
  defp arguments({:files, [{_, l}, {_, r}]}, _), do: %{"left" => l, "right" => r}
  defp arguments({:job, id, _, _}, _), do: %{"id" => id}
  defp arguments(_, _), do: %{}

  defp execute(ad, name, context, opts) do
    args = arguments(context, name)

    result =
      case ad.operational.actions[name].kind do
        :query -> Dispatcher.query(ad, name, args, policy: @policy)
        :compute -> Dispatcher.compute(ad, name, args, policy: @policy)
      end

    case result do
      {:ok, value, meta} -> output(ad, name, value, meta, opts)
      {:ok, value} -> output(ad, name, value, %{}, opts)
      {:error, reason} when is_atom(reason) -> fail(to_string(reason), opts)
      _ -> fail("operation failed", opts)
    end
  end

  defp output(ad, name, value, meta, opts) do
    if opts[:json] do
      IO.puts(Jason.encode!(%{provider: ad.id, action: name, result: value, metadata: meta}))
    else
      if is_binary(value), do: IO.write(value), else: IO.puts(Jason.encode!(value, pretty: true))
    end
  end

  defp reasons([]), do: "no matching operation or provider"

  defp reasons(rows),
    do: rows |> Enum.flat_map(fn {_, _, r} -> r.blocked end) |> Enum.uniq() |> Enum.join(", ")

  defp render(candidates, verb, opts) do
    rows =
      Enum.map(candidates, fn {_, _, r} ->
        if verb == "recon", do: r, else: Map.drop(r, [:contract, :intent, :source])
      end)

    cond do
      opts[:json] ->
        IO.puts(Jason.encode!(rows))

      rows == [] ->
        IO.puts("No matching operations")

      true ->
        for row <- rows do
          state = if row.blocked == [], do: "eligible", else: Enum.join(row.blocked, ", ")

          IO.puts(
            "#{row.coordinate}.#{row.action}  #{row.provider}  #{row.kind}  #{Enum.join(row.guarantees, ", ")}  [#{state}]"
          )

          if verb == "recon",
            do:
              IO.puts(
                Jason.encode!(
                  Map.take(row, [:resource, :authority, :intent, :contract, :source, :version]),
                  pretty: true
                )
              )
        end
    end
  end

  defp fail(message, opts) do
    if opts[:json], do: IO.puts(Jason.encode!(%{error: message})), else: IO.puts(:stderr, message)
    System.halt(1)
  end
end

HarnessOperations.main(System.argv())

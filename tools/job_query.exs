Code.require_file("entries.exs", __DIR__)

defmodule HarnessJobQuery do
  @behaviour LLMAgent.Tool.Kinds.Query

  def load_scheduler(base) do
    Code.compiler_options(ignore_module_conflict: true)

    sources =
      ~w(mission_scheduler/contract mission_scheduler/recovery mission_scheduler/mnesia mission_scheduler)

    {:ok, _, _} =
      Kernel.ParallelCompiler.compile(
        Enum.map(sources, &Path.join(base, "lib/llmagent/#{&1}.ex")),
        return_diagnostics: true
      )
  end

  def report(dir, %{"state" => "accepted", "evidence" => expected}) do
    with {:ok, bytes} <- File.read(Path.join(dir, "report.txt")),
         ^expected <- Base.encode16(:crypto.hash(:sha256, bytes)) do
      {:ok, bytes}
    else
      _ -> {:error, "report changed or unavailable"}
    end
  end

  def report(_, _), do: {:error, "report unavailable"}

  def inspect_job(dir, id) do
    case LLMAgent.MissionScheduler.status(Path.join(dir, "ledger.json"), id) do
      {:ok, job} ->
        # Keep dispatch tokens, arguments and the full plan private.
        events = job["record"]["events"]
        support = job["order"]["support"]
        # The scheduler's "attempt" value can contain a previous dispatch token.
        schedule = %{
          deadline_unix_seconds: support["deadline"],
          attempt_limit: support["attempts"],
          attempts_started: Enum.count(events, &(&1["state"] == "intent"))
        }

        Map.put(List.last(events), "schedule", schedule)

      {:error, :not_found} ->
        %{"state" => "no checkpoint"}

      _ ->
        nil
    end
  end

  def ad do
    actions = %{
      "list" => %{kind: :query, inputs: %{}, outputs: :job_summaries},
      "status" => %{kind: :query, inputs: %{id: :job_id}, outputs: :checkpoint_and_worker_state},
      "results" => %{
        kind: :query,
        inputs: %{id: :job_id},
        outputs: :report,
        pre: :accepted_and_digest_matches
      }
    }

    %{
      HarnessEntries.ad()
      | id: "local.harness.jobs",
        coordinate: "resource.harness.jobs",
        binding: {:module, __MODULE__},
        operational: %{closed: true, actions: actions},
        constraint: %{
          idempotency: Map.new(actions, fn {k, _} -> {k, :idempotent} end),
          blast_radius: Map.new(actions, fn {k, _} -> {k, :none} end)
        },
        affordance: %{
          declared: [
            %{
              intent: "Inspect audit jobs, worker status and verified reports",
              suits: "Local audit history",
              avoid_when: "Report contents are sensitive"
            }
          ],
          learned: [],
          open: false
        }
    }
  end

  @impl true
  def query("list", args) when args == %{}, do: run(["jobs"])

  def query(op, %{"id" => id}) when op in ["status", "results"] do
    if Regex.match?(~r/\A[0-9a-f]{24}\z/, id),
      do: run(["job", op, id]),
      else: {:error, :invalid_id}
  end

  defp run(args) do
    case System.cmd("tclsh", [Path.expand("../harness", __DIR__) | args], stderr_to_stdout: true) do
      {text, 0} -> {:ok, text, %{}}
      _ -> {:error, :job_unavailable}
    end
  end
end

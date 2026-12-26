# Run only the local computation. No application startup, agent or durable log.
alias LLMAgent.{Tool.Dispatcher, Tool.Policy, Tools.Discovery, Tools.ConfigJSON}
require Logger
Logger.configure(level: :error)
LLMAgent.Tool.Bindings.init_registry()
LLMAgent.Tool.Kinds.init_registry()
{:ok, _} = Discovery.start_link(consume_announcements: false)
ad = ConfigJSON.ad()
:ok = Discovery.register(ad)
[action | files] = System.argv()
keys = if action == "inventory", do: ["document"], else: ["left", "right"]

args =
  Map.new(Enum.zip(keys, files), fn {k, file} ->
    {:ok, %{type: :regular, size: n}} = File.lstat(file)
    if n > 65_536, do: raise("file too large")
    {:ok, handle} = Comn.Repo.File.open(file, root: Path.dirname(file))

    data =
      try do
        {:ok, loaded} = Comn.Repo.File.load(handle)
        {:ok, text} = Comn.Repo.File.read(loaded)
        text
      after
        Comn.Repo.File.close(handle)
      end

    {k, data}
  end)

case Dispatcher.compute(ad.coordinate, action, args, policy: %Policy{allow: [ad.coordinate]}) do
  {:ok, rows} ->
    IO.puts(Jason.encode!(rows, pretty: true))

  {:error, reason} when is_atom(reason) ->
    IO.puts(:stderr, Atom.to_string(reason))
    System.halt(1)

  _ ->
    System.halt(1)
end

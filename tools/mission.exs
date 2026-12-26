# A single read-only mission. No provider credentials or LLMAgent application startup.
[base, root, operation | ids] = System.argv()
Code.compiler_options(ignore_module_conflict: true)

sources =
  ~w(mission_scheduler/contract mission_scheduler/recovery mission_scheduler/mnesia mission_scheduler)

{:ok, _, _} =
  Kernel.ParallelCompiler.compile(Enum.map(sources, &Path.join(base, "lib/llmagent/#{&1}.ex")),
    return_diagnostics: true
  )

defmodule HarnessAudit do
  @behaviour LLMAgent.Tool.Kinds.Query
  alias LLMAgent.{MissionScheduler, Tool.Policy, Tools.Discovery, ToolAd}
  @coord "resource.harness.entries"
  @net """
  cpn-spec 1.0
  place todo -type m:item
  place done -type m:item
  init todo {n 1}
  transition inspect {
    in {todo item}
    out {done $item}
  }
  """

  defp ad do
    ToolAd.new(%{
      id: "local.harness.audit",
      coordinate: @coord,
      kinds: [:query],
      operational: %{closed: true, actions: %{"audit" => %{kind: :query}}},
      binding: {:module, __MODULE__},
      fidelity: :authoritative,
      lease: :permanent,
      constraint: %{idempotency: %{"audit" => :idempotent}, blast_radius: %{"audit" => :none}},
      affordance: %{declared: [], learned: [], open: false},
      provenance: %{
        source: "local.harness",
        produced_at: ~U[2026-12-25 00:00:00Z],
        based_on: [],
        signature: nil
      },
      meta: %{require_registration: true}
    })
  end

  defp order(id) do
    step = %{
      "coordinate" => @coord,
      "kind" => "query",
      "action" => "audit",
      "args" => %{},
      "pin" => ad().id
    }

    plan = %{"net" => @net, "revision" => "1", "steps" => %{"inspect" => step}}

    %{
      "situation" => %{"targets" => 5},
      "mission" => %{
        "id" => id,
        "principal" => "local-user",
        "goal" => "Inspect shared entries and skill drift"
      },
      "execution" => %{
        "plan" => "primary",
        "plans" => %{"primary" => plan},
        "success" => %{
          "condition" => "five entries reported",
          "confirm_with" => "read-back",
          "finalize_with" => "report"
        }
      },
      "support" => %{
        "resource" => "audit/" <> id,
        "attempts" => 1,
        "deadline" => System.system_time(:second) + 120
      },
      "coordination" => %{"owner" => "local-user"}
    }
  end

  @impl true
  def query("audit", args) when args == %{} do
    {summary, 0} = System.cmd("tclsh", ["harness", "status"])
    {details, 0} = System.cmd("tclsh", ["tools/audit.tcl"])
    {:ok, summary <> "\n" <> details, %{}}
  end

  defp digest(bytes), do: Base.encode16(:crypto.hash(:sha256, bytes))

  def start(dir, id) do
    file = Path.join(dir, "ledger.json")
    {:ok, _} = MissionScheduler.submit(file, order(id))
    LLMAgent.Tool.Bindings.init_registry()
    LLMAgent.Tool.Kinds.init_registry()
    {:ok, _} = Discovery.start_link(consume_announcements: false)
    tool = ad()
    :ok = Discovery.register(tool)

    host = %{
      policies: fn _ -> %{"operator" => %Policy{allow: [@coord]}} end,
      scope: fn _, step, provider -> provider == tool and step["args"] == %{} end,
      verify: fn _, {:ok, bytes, _} ->
        path = Path.join(dir, "report.txt")
        :ok = File.write(path, bytes, [:exclusive, :sync])
        ^bytes = File.read!(path)

        for name <- ~w(claude codex opencode hermes gemini) do
          true = Regex.match?(~r/^#{name} +(current|unmanaged|outdated) +/m, bytes)
        end

        {:verified, digest(bytes)}
      end
    }

    {:ok, accepted} = MissionScheduler.tick(file, host)
    %{"state" => "accepted"} = List.last(accepted["record"]["events"])
  end

  defp fail(message) do
    IO.puts(:stderr, message)
    System.halt(1)
  end

  defp state(id, checkpoint) when checkpoint in ["intent", "ready", "no checkpoint"] do
    case System.cmd("systemctl", ["--user", "is-active", "harness-" <> id],
           stderr_to_stdout: true
         ) do
      {_, 0} -> "running (#{checkpoint})"
      {_, status} when status in [3, 4] -> "interrupted (#{checkpoint})"
      _ -> "worker unknown (#{checkpoint})"
    end
  end

  defp state(_, checkpoint), do: checkpoint

  def show(dir, id, op) do
    case MissionScheduler.status(Path.join(dir, "ledger.json"), id) do
      {:ok, job} ->
        event = List.last(job["record"]["events"])

        if op == "results" do
          unless event["state"] == "accepted", do: fail("report unavailable")
          bytes = File.read!(Path.join(dir, "report.txt"))
          unless digest(bytes) == event["evidence"], do: fail("report changed")
          IO.write(bytes)
        else
          IO.puts("#{id} audit #{state(id, event["state"])}")
        end

      {:error, :not_found} when op != "results" ->
        IO.puts("#{id} audit #{state(id, "no checkpoint")}")

      _ ->
        fail("no valid checkpoint")
    end
  end
end

dir = Path.join(root, "state/jobs")

case {operation, ids} do
  {"list", []} ->
    for id <-
          Path.wildcard(Path.join(dir, "*"))
          |> Enum.map(&Path.basename/1)
          |> Enum.filter(&Regex.match?(~r/\A[0-9a-f]{24}\z/, &1)) do
      HarnessAudit.show(Path.join(dir, id), id, "status")
    end

  {op, [id]} ->
    true = Regex.match?(~r/\A[0-9a-f]{24}\z/, id)
    path = Path.join(dir, id)
    if op == "start", do: HarnessAudit.start(path, id), else: HarnessAudit.show(path, id, op)
end

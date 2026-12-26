defmodule HarnessEntries do
  @behaviour LLMAgent.Tool.Kinds.Query
  alias LLMAgent.ToolAd
  @coord "resource.harness.entries"
  def ad do
    ToolAd.new(%{
      id: "local.harness.audit",
      coordinate: @coord,
      kinds: [:query],
      operational: %{
        closed: true,
        actions: %{"audit" => %{kind: :query, inputs: %{}, outputs: :text}}
      },
      binding: {:module, __MODULE__},
      fidelity: :authoritative,
      lease: :permanent,
      constraint: %{idempotency: %{"audit" => :idempotent}, blast_radius: %{"audit" => :none}},
      affordance: %{
        declared: [
          %{
            intent: "Audit shared entries and skill drift",
            suits: "Local inspection",
            avoid_when: "A durable report is required"
          }
        ],
        learned: [],
        open: false
      },
      provenance: %{
        source: "local.harness",
        produced_at: ~U[2026-12-25 00:00:00Z],
        based_on: [],
        signature: nil
      },
      meta: %{require_registration: true}
    })
  end

  @impl true
  def query("audit", args) when args == %{} do
    {summary, 0} = System.cmd("tclsh", ["harness", "status"], cd: Path.dirname(__DIR__))
    {details, 0} = System.cmd("tclsh", ["tools/audit.tcl"], cd: Path.dirname(__DIR__))
    {:ok, summary <> "\n" <> details, %{}}
  end
end

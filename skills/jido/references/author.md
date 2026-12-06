# Author an agent

Choose the form from the intended owner of the definition. The runnable
[counter example](../examples/counter/README.md) uses the same state schema,
Action, and route for each form. It is pinned to Jido `3.0.0-beta.3`. Check
the target version's source and docs for API differences.

| Form | Authoring path |
| --- | --- |
| DSL | Define a module with `use Jido.Agent`, then declare `state` and `routes`. The module exposes its validated value through `definition/0`. |
| Elixir Map | Build an explicit map with a name, schema, and route handler. Use `Jido.Agent.define/1` for tagged validation results. Use the bang form for a fixed local definition that should fail at startup when invalid. |
| JSON | Store a versioned `jido.agent.definition` document. Use `Jido.Codec.decode_json/2` with `codec: Jido.Agent.Codec` and a trusted, scoped `Jido.Catalog`. Use `Jido.Codec.encode_json/2` to produce a reference document from a checked definition. |

Declare the required state and defaults. Specify which Signal type calls which
Action or Flow. Give Action inputs explicit schemas and preserve the state
contract when projecting results. For JSON, register the schema and every
referenced target under a stable ID and version. Resolve only through the
catalog the host provides. Apply host policy before loading or running an
external document.

A definition has no instance ID or live state. Instantiate it in a separate
step. Use the application's persistence boundary when the goal is to
restore live state after a restart.

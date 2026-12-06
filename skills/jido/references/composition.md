# System design options

Start with the behavior that the project needs. Use the matching guide and
check the installed version before you add another runtime component.

| Need | Approach | Evidence to collect |
| --- | --- | --- |
| Reuse a capability across Agent definitions | Use a Plugin when it needs its own state, routes, or runtime hooks. Keep ordinary functions or Actions when they suffice. [Plugin design](https://github.com/agentjido/jido/blob/v3.0.0-beta.3/guides/plugins/plugin-design.md) | Check the Plugin's state ownership, startup, and shutdown under supervision. |
| Turn a timer, subscription, or outside event into input | Use a supervised adapter or a managed Sensor where supported. Map the input to a Signal at the boundary. [Managed Sensors](https://github.com/agentjido/jido/blob/v3.0.0-beta.3/guides/built-in-plugins/managed-sensors.livemd) | Check startup, input validation, duplicate handling, and shutdown without live services first. |
| Coordinate agents with separate state or lifetimes | Use topology members and declared connections when the root definition owns the group. Choose the owner of each state field and each Signal. [Agent topology](https://github.com/agentjido/jido/blob/v3.0.0-beta.3/guides/composition/declare-agent-topology.livemd) | Check delivery and child restart. Check which caller owns completion if a child fails or times out. |
| Model legal state transitions or reactive control | Use a statechart for named states, event transitions, and guards. Consider a behavior tree for reactive choices that a tree of conditions explains. Check which Plugin or compatible package the target release supports. | Check permitted and rejected transitions or branches with deterministic inputs. |
| Restore state or resume a Flow after loss | Use a persistence adapter, stable instance namespace, and stable Agent Address. An authored Flow on a durable server can checkpoint in-flight work. [Durability model](https://github.com/agentjido/jido/blob/v3.0.0-beta.3/guides/durability/durability-model.md) | Reopen the same address under a replacement activation. Check saved state, waits, revisions, and the fate of effects across a failure. |
| Use a model for uncertain input or tool selection | Choose a core `Jido.AI` reasoning Flow by its output and tool contract. Set limits for calls, time, and tool authority. [Reasoning matrix](https://github.com/agentjido/jido/blob/v3.0.0-beta.3/guides/reference/reasoning-strategy-matrix.md) | Use a deterministic inference client first. Check structured results, bad outputs, tool policy, and limits before a live provider call. |
| Diagnose slow, failed, or stuck Turns | Inspect AgentServer status and snapshots. Use telemetry and correlate the Signal, Turn, and agent identifiers. [Observe Turns](https://github.com/agentjido/jido/blob/v3.0.0-beta.3/guides/operations/observe-agent-turns.livemd) | Match symptoms to admission, execution, commit, or effects. Check behavior under the application's configured deadlines. |

Keep persistence and delivery requirements explicit. Committed state,
resumable Flow progress, and external effect delivery have different
failure paths. If the design requires reliable external delivery, include an
application-owned delivery record and an idempotency contract with the
recipient. Test restart and retry with the selected store.
[Recovery and effect limits](https://github.com/agentjido/jido/blob/v3.0.0-beta.3/guides/durability/recovery-and-effect-limits.md).

Consult the [package index](packages.md) when core does not provide a needed
capability. Verify compatibility before adopting an optional package.

# Jido package index

Inspect the target dependency declarations and lockfile before recommending an
addition. Choose by capability. Reuse a compatible dependency when it already
serves the goal. Verify the Jido version constraint, distribution source, and
support status against the owning package before proposing a Mix dependency.
Name any prerelease or Git requirement. Add and fetch a dependency only when
the request authorizes installation.

| Package | Select for | Guidance |
| --- | --- | --- |
| [`jido`](https://github.com/agentjido/jido) | Agent definitions, Actions, Signals, Flows, runtime execution, and core AI. | See [core primitives](system.md) and [system design options](composition.md). The consolidated beta.3 includes these capabilities in one package. |
| [`jido_memory`](https://github.com/agentjido/jido_memory) | Recall of facts, prior resolutions, or evidence across turns. | Recipe pending. Check the v3-compatible package line and the store contract. |
| [`ash_jido`](https://github.com/agentjido/ash_jido) | Use selected Ash operations as Jido Actions. | Recipe pending. Keep authorization and domain rules in Ash. |
| [`jido_chat`](https://github.com/agentjido/jido_chat) | Exchange messages with chat providers and manage rooms where required. | Recipe pending. Match the provider and compatible release line. |
| [`jido_connect`](https://github.com/agentjido/jido_connect) | Use typed external service connectors. | Recipe pending. Check branch support before proposing adoption. |
| [`jido_harness`](https://github.com/agentjido/jido_harness) | Run coding-agent CLI tasks and sessions. | Recipe pending. Check CLI support and session guarantees. |
| [`jido_realm`](https://github.com/agentjido/jido_realm) | Give agents a workspace with files and provider-specific execution or retention. | Recipe pending. Check provider capabilities. |
| [`jido_ui`](https://github.com/agentjido/jido_ui) | Render agent UI through an independent renderer. | Recipe pending. Check experimental support limits. |
| [`jido_studio`](https://github.com/agentjido/jido_studio) | Inspect and debug agents in a Phoenix dashboard. | Recipe pending. Confirm a v3-compatible source before recommending installation. |

For example, use core for support intake and triage. If the agent must recall
earlier resolutions across turns, recommend `jido_memory` when compatible.
If it only needs to restore its current state after restart, evaluate core
persistence first. Use `ash_jido` when Ash owns ticket operations and
`jido_chat` when a chat provider is part of the goal.

A pending recipe identifies a candidate package. Use its versioned source for
implementation and report any unverified compatibility. Promote an entry to a
bundled recipe after an isolated example compiles and verifies the capability
against a recorded Jido version.

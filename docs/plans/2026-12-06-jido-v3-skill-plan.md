# Jido v3 skill plan

**Status** — Core guides and doctor implemented. Advanced recipes and host
checks are open.

**Last reviewed** — 2026-12-06

## Goal

Make `$jido <goal>` an entry point for Jido v3 development. Use the Elixir
skill's **Understand → Write → Verify** flow. Start with the caller's goal
and show only the relevant level of detail. A first-time user should be able
to explain the parts, build one working behavior, and check it locally.
[Jido skill](../../skills/jido/SKILL.md) and
[Elixir skill](../../skills/elixir/SKILL.md).

## What the skill shows

| Request | Start here | Add detail when needed |
| --- | --- | --- |
| `$jido help` | Three starting requests. | `$jido help advanced` shows the guide table. |
| `$jido explain why this agent uses a Signal` | Purpose of the Signal and the route it selects. | Trace the caller, payload validation, and delivery if the project uses them. |
| `$jido build a ticket intake agent` | One input, Action or Flow, and checked result. | Add state, supervision, delivery, or recovery if the goal requires those capabilities. |
| `$jido doctor` | Identify the dependency and run the local probe. | Inspect the first failed stage and distinguish declared, locked, and loaded versions. |

## Work in order

1. **Core skill and local check — implemented.** Route by goal. Explain the
   path from a Signal through a route and handler to a Turn, state, and
   Directives. Retain the DSL, Map, and JSON counter. Add a two-step Flow
   with a typed Signal and check it under supervision. Load the doctor from
   the skill package and use the same local fixture. [Package checks](../routines/jido-package.md).
2. **Check first use in a fresh host session.** Try bare invocation, both
   help requests, one read-only explanation, one scoped build, and doctor.
   Accept when each request loads only relevant guidance, respects the
   requested scope, and reports a concrete result.
3. **Add advanced recipes on the same example.** First add a Flow with a
   branch and collected failures. Then add a Plugin or managed Sensor and
   a named child Agent. Add a durable wait with a replacement activation.
   Finish with a deterministic AI tool call. Accept each recipe when it
   has a caller-facing check, one failure case, and the exact tested Jido
   version. Link each recipe from the guide that needs it.
4. **Qualify later Jido versions and integrations.** Rerun the examples and
   doctor when the supported v3 baseline changes. Record API changes and
   version limits in the affected guide. Promote optional integrations
   after a pinned example proves the required capability.
   [Package index](../../skills/jido/references/packages.md).

## Initial evidence

The counter and ticket triage passed nine ExUnit tests with Jido
`3.0.0-beta.3`. The examples and doctor passed on Elixir `1.20.5` with OTP
`29` through the documented Mix commands. They also passed on Elixir
`1.19.5` with OTP `28` through direct Elixir execution after the sandbox
blocked that Mix version's local socket. Doctor exited with status `1` for
a missing Jido build and for a Jido `2.4.0` build. The
[published Hex prerelease](https://hex.pm/packages/jido/3.0.0-beta.3) is the
baseline for these results.

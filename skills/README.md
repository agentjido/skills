# AgentJido skill packages

| Public skill | Entry point |
| --- | --- |
| Jido v3+ development | [`jido/SKILL.md`](jido/SKILL.md) |
| Elixir development and maintenance | [`elixir/SKILL.md`](elixir/SKILL.md) |

Each entry point owns activation, authority, workflow, and verification.
Publish its supporting files in the same package. The Jido package includes
guides for [core primitives](jido/references/system.md), a
[package index](jido/references/packages.md), and a
[local installation check](jido/references/doctor.md).

## Checks

Run from the repository root:

```sh
elixir scripts/validate_release.exs
elixir scripts/validate_jido_package.exs
elixir skills/catalog.exs --check
```

Run the [counter](jido/examples/counter/README.md) and
[ticket triage](jido/examples/triage/README.md) ExUnit checks in an isolated
Mix project.

# Host compatibility and package details

Status: Reference; host-specific runtime checks remain limited

Last reviewed: 2026-12-06

Use [the installation guide](../guides/installation.md) first. It uses
`npx skills`, the main install path.

## Public package shape

The repository contains two public Agent Skills:

```text
skills/jido/SKILL.md
skills/elixir/SKILL.md
```

A host discovers the top-level skill manifests. Each skill loads its
references and examples as needed.

The beta install was checked with `skills` 1.10.1 from a local checkout.
It listed and copied both skills into a Codex project.

## Package structure

```text
skills/jido/SKILL.md             Public Agent Skill
skills/jido/references/          Jido v3+ guides and package index
skills/jido/examples/            Runnable Jido examples
skills/elixir/SKILL.md           Public Agent Skill
skills/elixir/references/        Elixir methods and package guidance
skills/README.md                 Package and maintenance guide
skills/catalog.exs               Optional local package view
```

The package uses the [Agent Skills format](https://agentskills.io/specification).
It has no build step, runtime service, required MCP server, or hook.
`skills/catalog.exs` is an optional development app.

The `private: true` field in `package.json` prevents accidental npm
publication. The skills are available from the public GitHub repository.

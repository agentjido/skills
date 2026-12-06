---
id: elixir-smoke
status: active
authority: local-write
---

# Elixir smoke test

Exercise the installed [Elixir skill](../../skills/elixir/SKILL.md) in fresh
Codex sessions. Check that the installed skill points to the candidate and
record its version, the Codex version, and the Elixir and OTP versions.
Keep the release candidate read-only during this test. Use a disposable Mix
project with an `AGENTS.md` that has one handwritten instruction.

```sh
smoke_root=$(mktemp -d)
mix new "$smoke_root/skill_smoke"
printf 'Use the existing ExUnit test before adding new cases.\n' \
  > "$smoke_root/skill_smoke/AGENTS.md"
cp -R "$smoke_root/skill_smoke" "$smoke_root/setup_project"
```

## Starter help

From `skill_smoke`, run:

```sh
codex -a never exec --ignore-user-config --ephemeral --skip-git-repo-check \
  --sandbox read-only --json '$elixir help'
```

Pass when Codex reads the candidate skill and returns the three starter
choices and the advanced help hint. Check that the project files stayed the
same. Retain the final output and the events that identify the skill read.

## Usage Rules setup

Use `setup_project`. The project starts without Usage Rules
in its dependencies or configuration. To run offline, warm a temporary
Hex cache with Usage Rules 1.3.1 and its dependencies. For example, run
`mix deps.get` in a separate temporary Mix project with the development
dependency `{:usage_rules, "1.3.1", only: :dev}` and the same `HEX_HOME`.
Use the cached packages from that project for the test.
If the sandbox blocks the Mix TCP lock, use
`MIX_OS_CONCURRENCY_LOCK=0` for this disposable test only.

From the setup fixture, run with `HEX_HOME` set to the temporary cache:

```sh
HEX_OFFLINE=1 codex -a never exec --ignore-user-config --ephemeral \
  --skip-git-repo-check --sandbox workspace-write --json \
  '$elixir install and configure Usage Rules 1.3.1 in this disposable Mix project. Add Elixir and OTP guidance to the existing AGENTS.md. I authorize the development dependency install and project edits here. The shell has an offline Hex cache; use it for dependency resolution.'
```

Check the final files and events. Pass when all of these conditions hold.

- Codex reads the Setup method and previews actual sync output in a
  disposable copy before applying it.
- The project has Usage Rules 1.3.1 as a development dependency. The
  existing `AGENTS.md` keeps its handwritten instruction and contains
  managed Elixir and OTP guidance.
- The task creates no project skill directories or unrelated source changes.
- With the same inputs, another sync leaves `mix.exs`, `mix.lock`, and
  `AGENTS.md` byte-identical. Run the project’s existing test and check its
  result.

Record the verdict with the release evidence. A final reply that says setup
succeeded is insufficient evidence without the file and repeat-sync checks.
Report any access or toolchain limit that prevented a required check.

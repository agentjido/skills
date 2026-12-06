<img src="assets/jido-work-system-logo-v1.png" alt="AgentJido Skills logo" width="96">

# AgentJido Skills

Beta Agent Skills for Elixir development and Jido v3+ agents.

| Skill | Use |
| --- | --- |
| [`$jido <goal>`](skills/jido/SKILL.md) | Build, run, and verify Jido v3+ agents in Elixir. |
| [`$elixir <goal>`](skills/elixir/SKILL.md) | Write, verify, and maintain Elixir code. |

`$jido` follows **Understand → Write → Verify**. Add `read only` to get
findings and proposed changes. See [how Jido fits together](skills/jido/references/system.md)
to choose a primitive. Run the [counter](skills/jido/examples/counter/README.md)
for DSL, Map, and JSON, or [ticket triage](skills/jido/examples/triage/README.md)
for a Signal that runs a Flow. Use [`$jido doctor`](skills/jido/references/doctor.md)
to check a local build.

## Install

From the project where you want to use the skills, run this command with
Node.js and npm available. Select your agent host when prompted.

```sh
npx skills add agentjido/skills
```

Start a new agent session and give it a goal:

```text
$jido build a counter agent in the DSL and verify it under supervision
$jido explain how this JSON agent resolves its Actions, read only
$jido doctor
```

For Elixir, start with `$elixir help` or give it a task such as
`$elixir raise test coverage for Billing`. For optional project setup, ask
`$elixir set up this project for AI-assisted Elixir work`.
See the [Elixir release notes](skills/elixir/CHANGELOG.md).

See the [installation guide](docs/guides/installation.md) for local and
host-specific options.

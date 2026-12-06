# Install the skills

Status: Current

Last reviewed: 2026-12-06

## 1. Install the skills

Use a terminal with Node.js and npm available. From the project where you want
to use the beta skills, run:

```sh
npx skills add agentjido/skills
```

Select your agent host when prompted. Choose `jido` for Jido v3+ agent
development and `elixir` to write, verify, and maintain Elixir code. You can
install both or select one with `--skill jido` or `--skill elixir`.

## Review the trust boundary

Skills are agent instructions and can include scripts or supporting files.
Treat an installed skill pack like installed software:

1. Review the `SKILL.md` and support files for each skill you install.
2. Use a reviewed release or source revision for team deployment.
3. Confirm the requested file, command, network, and account access before use.
4. Require explicit approval for writes, publication, deletion, purchases, or
   other high-impact actions.
5. Review each private or third-party skill before you install or enable it.
   Jido does not validate skills supplied outside this package.

The skills run in your agent host. Network access depends on your host, the
installer, and the tools you ask the agent to use.

## 2. Start an agent session

Start a new session after installation. Skill invocation syntax depends on
the host. The examples below use Codex syntax.

## 3. Try a skill

Provide the source material and the result you need. For example:

```text
$jido build a Jido v3 counter agent in the DSL and verify it under supervision
$elixir help
$elixir raise test coverage for Billing
```

State the result and any limits in the request. Add `read only` for a report.

## Other install options

To select a host in the command:

```sh
npx skills add agentjido/skills --agent codex
```

Use `--agent claude-code` or `--agent cursor` for those hosts.

To install from a local checkout, replace `/path/to/agentjido-skills` with
its path:

```sh
npx skills add /path/to/agentjido-skills
```

See [host compatibility](../reference/host-compatibility.md) for alternative
host instructions, package structure, and known verification limits. Included
plugin manifests do not establish tested runtime support for each host.

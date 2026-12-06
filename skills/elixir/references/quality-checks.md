# Code quality

Inspect project instructions, CI, Mix aliases, and tool configuration. Prefer
the project command if it already runs the applicable checks. Check its side
effects before running it, especially in read-only mode.

| Check | Use it for |
| --- | --- |
| Formatter and compiler | Check formatting and compiler diagnostics. Use the project's warnings policy. |
| Credo | Run the configured `mix credo` check. Assess findings against local rules and the affected code. |
| Doctor | Run the configured `mix doctor` check for documentation and typespecs. Check that additions describe real contracts. |
| Dialyzer | Run the configured `mix dialyzer` or project equivalent. Check type and call-chain evidence. Account for PLT generation and its cost. |
| xref | Use supported commands such as `mix xref graph` or `mix xref callers Module` to examine dependencies and callers. Distinguish compile, export, and runtime edges. |

If a tool is unavailable, report it and continue with the checks the project
supports. Keep existing thresholds and rules in effect. For each relevant
finding, record the command, evidence, impact, and disposition. Check that
a fix resolves the cause before it suppresses a warning.

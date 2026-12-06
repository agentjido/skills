# Elixir skill plan

**Status** — First release implemented locally as
[`$elixir` 0.5.0](../../skills/elixir/CHANGELOG.md). Later methods are planned.

**Last reviewed** — 2026-12-06

**Owner and acceptor** — Mike Hostetler

## Purpose

Make `$elixir` the one command a developer needs to understand, change, and
verify Elixir code. A developer who is new to Elixir can start with a normal
request and get a useful result. Each task introduces the concepts and tools
that help with that task. An experienced developer can select the same methods
directly and ask for more depth.

The first release should answer questions about an existing project, deliver
small verified changes, raise test coverage, and set up optional project
guidance for agents. Later work adds more procedures to the same command.
This plan covers the Elixir skill, its methods, and its help. Release approval
and changes to other skills are separate decisions.

## Starting point

The current skill uses Understand → Write → Verify. It already has guidance
for ExUnit and coverage, dead code, code quality, OTP design review, property
and fuzz tests, and Lean proofs with Lynx. The design review also has package
guides for Ash, Phoenix, and Jido. Reuse these procedures and references when
they cover the requested result. [Current skill](../../skills/elixir/SKILL.md)
· [Verification guide](../../skills/elixir/references/verify.md)
· [Package index](../../skills/elixir/references/design-review/references/package-index.md)

## What developers see as they learn

| When | What the developer sees | Example request |
| --- | --- | --- |
| First use | Start with the project and the requested result. Explain the first relevant Mix command and show what it proves. Offer one next step when it follows from the result. | `$elixir show me where to start in this repo` |
| During everyday work | Introduce one relevant concept when it affects a choice or explains an error. Show the module, test, or configuration that makes the explanation concrete. | `$elixir fix this failing test and explain the error` |
| When a pattern repeats | Offer the method that saves repeated work. For example, after the developer asks how to give agents the same package guidance each time, show the setup path and explain Usage Rules in plain language. | `$elixir set up this project for AI-assisted Elixir work` |
| When the goal needs more depth | Open the relevant package or advanced references. Start with the project’s versions and use an example from the affected code. An explicit request can reach this level on the first turn. | `$elixir explain what happens when this worker crashes` |

Exact `$elixir help` shows three starting requests for **understand a project**,
**change and test code**, and **set up project guidance**. It also shows how to
ask for more methods. `$elixir help advanced` lists the full method library,
including package and runtime work. Both return help. A bare `$elixir` uses a
clear goal from the current conversation and asks for a goal when none is clear.

Beginner wording comes from the request and the conversation. Start with
plain language when experience is unknown. Give a short explanation with a
source reference and a way to check it. A developer can ask for a walkthrough,
an exercise, or a terse result. A request for explanation or practice starts
with a read-only walkthrough. A request to make a change can include a short
explanation as part of the result.

## Scope and priority

| Priority | Aspect | What the skill should cover |
| --- | --- | --- |
| First release | Project setup and orientation | Elixir and OTP versions, IEx, Mix tasks and umbrella apps, dependencies and lockfiles, project layout, environments and configuration, existing checks, and what runs when the project starts. Offer a small script or a Mix project when the developer explicitly asks to start one. Include optional Usage Rules setup. |
| First release | Read and write Elixir | Modules and functions, immutable data, pattern matching, guards, pipes, maps and structs, `Enum` and streams, tagged results, and error handling. Explain these through a real caller or a small runnable example. |
| First release | Debug, test, and raise coverage | Read compiler errors and stack traces, reproduce failures, use ExUnit and doctests, test public behavior and error paths, and measure coverage before and after a change with the project’s configured command. |
| Next | Explain and maintain existing code | Adapt Neckbeard into a read-only source trace with file references. Add dead-code removal, public typespecs and documentation, and configured static checks. Check framework-generated calls and public callers before removing code. |
| Next | OTP and runtime behavior | Applications, supervision trees, processes and mailboxes, state ownership, Tasks and GenServers, links and monitors, timeouts, restart behavior, and test synchronization. Add logging, telemetry, and release configuration when they explain a runtime result. |
| Next | Core frameworks and packages | Keep Ash, Phoenix and LiveView, and Jido guidance available where it applies. Add Ecto guidance for data access, changesets, transactions, and migrations. Within Ash, prioritize resource actions, policy tests, and data-layer changes, in that order. |
| Later, when a task needs it | Advanced techniques | Behaviours, protocols, macros and generated code, property and fuzz tests, profiling, performance and memory measurement, distributed BEAM, library packaging and compatibility, and formal verification with Lynx and Lean. Promote a topic to the help menu when it has a distinct procedure and a useful example. |

Start with the simple project trace in the first release. Add the richer
Neckbeard procedure when the trace crosses multiple apps, services, or docs.
Use the existing advanced references when an early request calls for them.
The priorities set the order for authoring and review. All named methods are
available directly as soon as their procedures are ready.

## Router and method library

Keep one short `SKILL.md` with Understand → Write → Verify. It reads
`references/registry.md` to map the requested result to a method. Keep each
new procedure under `references/methods/<name>/method.md`. Link to the
existing references from those procedures, and keep the registry as the source
for both help views. Give each method a name, when to use it, necessary inputs,
the procedure, and the evidence it returns. Give each route one matching
request and one similar request that takes a different route.

- Use `$elixir <goal>` for ordinary requests. A named selection uses
  `$elixir use <method> to <goal>`. Inspection verbs and `read only` set
  read-only scope. Method selection uses the authority of the request.
- Select by result. Load the smallest set of package references that the
  affected dependency versions and code paths support. General Elixir work
  uses the base procedure when a specialist method is unnecessary.
- Give a framework its own method when the procedure and proof differ from
  general Elixir work. For example, coverage for a Phoenix app uses the
  coverage method with Phoenix test guidance if relevant. Adding an Ash
  resource action can use a dedicated procedure that checks the action and
  its policy through the caller-facing interface.
- For Jido agent construction or supervised execution, `$jido` remains
  available as a direct entry point. An Elixir maintenance request can use
  bundled Jido guidance in the same task.

A package-first library would make a specific framework easy to browse and
repeat common work such as coverage, debugging, and types across packages.
Use result-based methods with package references so a single request can also
span frameworks. Keep dedicated package methods for work with distinct steps.
[Current package guidance](../../skills/elixir/references/design-review/references/package-index.md)

## Setup method for Usage Rules

Use `$elixir set up this project for AI-assisted Elixir work` to introduce the
method. Explain Usage Rules as guidance that helps a coding agent work with
the packages the project uses. Show one actual rule or link and explain when
it helps. The developer can also ask to check, configure, or refresh Usage
Rules by name.

The upstream guide documents project configuration in `mix.exs`, built-in
Elixir and OTP rules, rules from dependencies, and synchronization with
`mix usage_rules.sync`. It also documents optional skill generation and
cleanup of stale managed entries. These capabilities are version-dependent.
Use the docs and task help for the project's compatible version.
[Usage Rules guide](https://usage-rules.hexdocs.pm/readme.html)
· [Sync task](https://usage-rules.hexdocs.pm/Mix.Tasks.UsageRules.Sync.html)

1. **Inspect.** Locate the Mix root or intended umbrella app. Read the Elixir
   and OTP constraints, lockfile, existing Usage Rules config, dependency
   rules, and the project’s agent instructions. Identify the existing
   managed output and the instruction file the host can read. A check or
   read-only request returns the status and an exact proposal. If there is no
   Mix project, explain that this setup needs one and show the starting path
   that fits the developer’s goal.
2. **Choose a compatible setup.** Reuse a working setup and its destination.
   For a new setup, propose the repo’s supported agent instruction file,
   such as `AGENTS.md`, plus a small list of relevant dependency rules.
   Prefer links for long guidance when the host and target checkout can
   resolve them. Add built-in Elixir or OTP rules when they serve the
   project. Keep optional skill generation for a separate explicit request.
   When a dependency ships no rules, use its versioned docs or local guides.
   If the tool or host is incompatible, report why and continue with those
   sources directly.
3. **Preview and apply within the request.** Show the proposed changes to
   `mix.exs`, `mix.lock`, and the selected output, including any managed
   entries that will be removed. Apply the proposed sync in a temporary copy
   to get the preview diff. When installation is requested, use a
   compatible development dependency and the existing project convention
   for dependency setup. Use Igniter when the project already uses it and
   the selected version supports that route. Otherwise follow the documented
   setup for that version. Preserve handwritten instructions and unrelated
   lockfile entries. Keep the configured files inside the intended project.
4. **Verify and teach.** Check that the resulting guidance is readable from
   the host's instruction file, and that its links resolve in the intended
   checkout. Run sync again with the same inputs and confirm it produces no
   extra changes. Report changed files, the source of the rules, and when to
   refresh them. If setup fails, restore only changes from this attempt and
   report any partial state the developer needs to resolve.

## Implementation sequence

Each Task requires separate implementation authority. The implementation
owner records the result and evidence for Mike Hostetler to accept.

| Task | Depends on | Result and acceptance check |
| --- | --- | --- |
| E1. Add the router and help | Plan approval | One registry backs both help views. Check exact help, named method, a natural request, bare invocation, an unknown method, and the base path. Existing plain-language calls still reach their procedures. |
| E2. Confirm Usage Rules compatibility | Plan approval | In temporary projects, record the supported version, config form, install route, managed files, and repeat-sync behavior. Include a project with existing instructions and an unsupported case. This evidence defines what E4 can implement. |
| E3. Author first-use and coverage methods | E1 | Deliver a project walkthrough, a small debug or test change, and a coverage improvement through `$elixir`. Use current guidance. The walkthrough stays read-only. The coverage result gives comparable before and after evidence and verifies behavior with useful assertions. |
| E4. Author the setup method | E1, E2 | Give instructions for inspect, configure, and refresh. Verify preservation of handwritten instructions, supported install or reuse, and fallback with no dependency change when unsupported. |
| E5. Review the first release | E3, E4 | Run the pilot cases below. Compare the first-use response and the actual changes with the plan. Return evidence and any limits for acceptance. |
| E6. Add maintenance and package methods | E5 | Start with source tracing, dead code, and typespecs. Then add OTP and package methods where a real task needs them. Check one adjacent routing case per method and keep help accurate. |

Review the router and compatibility findings after E1 and E2. Resolve any
unsupported setup claims before E4. Review the first release with the owner
before expanding the library. During migration, link each registry entry to
its current reference first. Move a reference only after its callers and
links are identified. Revert the affected router or method change if a
previous request stops working.

## Pilot and acceptance

Use these cases for further review of help, method selection, and workflow
behavior. The first local pilot evidence is recorded below.

| Input | Evidence to return |
| --- | --- |
| A developer new to Elixir asks where to start in an unfamiliar Mix project | A source-backed tour, one safe command or equivalent check, and an explanation of what it shows. The developer can state the next action without learning tool names in advance. |
| Someone asks to raise coverage in one app, then repeats the request with `read only` | Both select coverage. The first verifies useful tests against the chosen scope and reports before and after values. The second leaves the target unchanged and reports a baseline or a concrete reason it could not run. |
| A supported project already has handwritten agent instructions and a managed rules section | The proposed diff preserves the handwritten text. Sync manages only the expected entries and files. A second sync is stable. |
| A supported empty setup and an unsupported or unavailable setup | The requested install path uses only compatible dependencies and shows where the rules are read. The unsupported case still returns a working way to consult package docs and leaves dependencies alone. |
| A failed setup after a partial write | The project retains unrelated changes. The method restores its own edits or names the exact files and remaining state. |
| An experienced developer requests an OTP review or names an advanced method | The result goes straight to the relevant procedure and gives reproducible evidence for its findings. |

Run the package structure check and check registry names, links, and example
routes directly. Use a disposable Mix project for setup and an existing
Elixir project or small fixture for the task checks. A proposed pilot is one
developer new to Elixir and one experienced developer, each using their own
wording. Report which prompts worked, where they needed help, and which
results were verified. The owner decides when that evidence is enough to
publish the skill.

## 0.5.0 pilot results

The local pilot used disposable Mix projects with Elixir 1.20.5 and Erlang/OTP
29. The [routing cases](../../skills/elixir/references/routing-cases.md)
were checked directly against the starter menu, registry, and method files.

| Flow | Observed result |
| --- | --- |
| First project tour and debug | Traced a small Mix project from `mix.exs` to the public function and its ExUnit tests. Reproduced a focused assertion failure, identified the wrong expected value, and corrected it. Both focused tests passed. |
| Coverage | The same `mix test --cover` command measured 50% with one test and 100% after a test for invalid input. An earlier baseline in an isolated copy returned 50% and left the target file hashes unchanged. |
| Setup | Installed Usage Rules 1.3.1 as a development dependency with Igniter 0.9.0. Sync added Elixir, OTP, and one local package’s rules to `AGENTS.md`. It preserved the handwritten text, generated no skills, and left the files byte-identical on a repeat apply. |
| Preview and recovery | Native dry-run omitted a managed rule removal that actual sync applied. The method therefore uses a disposable apply and file diff for preview. The incompatible-runtime case stopped before dependency changes. Restoring the proposed config preserved the unrelated test file. |
| Package | The skill catalog, package structure, and release validators passed. The release validator ran in a temporary copy without installed example dependencies. |

### Fresh Codex smoke test

**Verdict** — Pass for the tested Codex CLI path.

The [smoke test](../routines/elixir-smoke.md) ran in two fresh, ephemeral
Codex CLI 0.169.1 sessions with Elixir 1.20.5 and Erlang/OTP 29.

- Exact `$elixir help` loaded skill version 0.5.0 and returned the three
  starter choices and the advanced help hint. The session only read the
  skill and registry files.
- The setup session read the Setup method, ran sync in a disposable
  preview copy, and installed Usage Rules 1.3.1 from an offline Hex cache.
  The applied config selected only the requested Elixir and OTP rules.
- The independent check found changes only in `mix.exs`, `mix.lock`, and
  `AGENTS.md`. The handwritten instruction stayed intact. Repeat sync left
  these files byte-identical. Formatting passed. ExUnit passed one doctest
  and one test.
- The skill catalog, package structure, and release validators passed.

A usability session with a developer new to Elixir remains a further check.

## Decisions for later work

- Confirm the order of later package work. The proposed order is Ash first,
  then Ecto and Phoenix or LiveView, with the
  existing Jido guidance available throughout.
- Verify the next host's instruction and link behavior when the release
  adds support for that host.

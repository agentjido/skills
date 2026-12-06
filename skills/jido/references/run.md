# Run and verify an agent

Use the [counter](../examples/counter/README.md) for the three definition
forms and [ticket triage](../examples/triage/README.md) for a Flow that returns
a reply. Both examples use Jido `3.0.0-beta.3`.

## Run a turn on a value

1. Instantiate the definition with `Jido.Agent.instantiate/2` or its bang
   form. Supply an ID and any initial state the schema requires.
2. Build the input Signal with `Jido.Signal.new/3` or the agent's generated
   Signal helper for a named route.
3. Call `Jido.Agent.cmd/3` and inspect the next agent and returned Directives.
   The caller owns this value. The call does not dispatch Directives.
4. Assert the expected state, replies or Directives, and relevant error
   paths. Use a deterministic Action for a local example.

## Run under supervision

1. In an app, use its supervised Jido instance. One way to add it to the app
   supervisor is `{Jido, name: MyApp.Jido}`. In a test, start an isolated named
   instance under the test supervisor.
2. Start the agent with `Jido.start_agent/3`. Supply a unique Agent ID when
   passing a definition or module. An instantiated Agent value already has
   an ID and state.
3. Wait for readiness and send a Signal with `Jido.AgentServer.call/3`.
   Check the Turn status and read the committed state with `snapshot/2`.
   In beta.3, `{:ok, %Jido.AgentServer.TurnResult{}}` means the server accepted
   the request. Check `status: :committed` for a successful commit and read
   `reply` if the route returns one. `{:error, reason}` indicates rejection
   or a transport error. A caller timeout can leave accepted work running.
4. Stop the instance the example started. In tests, use supervision and
   bounded waits. Run only effects that the user authorized.

Use the project's installed version to confirm return values. Test effects in
a local fixture with a bounded receive or observable state. Confirm that a
failed pre-commit Turn leaves committed state unchanged. If an effect fails
after commit, check how that failure is observed and how the application
retries it. Use the [system design options](composition.md) if the check
requires recovery or a persistent store.

## Find the failed stage

1. Run the handler through Exec to check the input, context, and output.
2. Run `Agent.cmd/3` on a value to check routing, state projection, and
   Directives. Examine the original state and the candidate.
3. If the value check passes and the live call fails, inspect the server's
   status, readiness, admission, and submitted Turn result. Check the
   snapshot independently of effects. Use the
   [versioned AgentServer API](https://github.com/agentjido/jido/blob/v3.0.0-beta.3/lib/jido/agent_server.ex)
   to interpret the result and deadlines.

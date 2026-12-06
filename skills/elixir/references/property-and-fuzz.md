# Property and fuzz tests

1. Name the contract and a useful invariant. Examples include a round trip,
   idempotence, valid output after a state transition, or a bound on the work
   a function can perform. Use the project's existing property-test tooling,
   such as StreamData when it is configured.
2. Generate inputs that exercise meaningful cases, including boundary values.
   Compare with an independent expected result where practical. For
   stateful code, generate valid command sequences and check the state and
   effects after each transition.
3. For fuzzing, select the input boundary and the failure it must handle.
   Include malformed or truncated input and unexpected values. Specify the
   allowed rejection results. Bound the input size, test count, and runtime.
   Isolate crashes and effects when the test needs a separate process.
4. Record a reproducible seed, minimized case, or failing corpus input.
   Preserve a confirmed defect as a deterministic regression test. Report
   the limits of the run and use the project's tooling and dependency rules.

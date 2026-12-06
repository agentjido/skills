---
id: jido-package
status: active
authority: read-only
---

# Jido package

Check the public skill surface after a Jido package change. Verify the Jido
manifest, guide links, example files, and doctor script.

From the repository root, run:

```sh
elixir scripts/validate_release.exs
elixir scripts/validate_jido_package.exs
```

For changes to the executable guides, follow the
[counter](../../skills/jido/examples/counter/README.md) and
[ticket triage](../../skills/jido/examples/triage/README.md) instructions in
an isolated Mix project. Check the [doctor](../../skills/jido/references/doctor.md)
on that build and in a Mix project with no Jido dependency. Record the
tested Jido version and the check results.

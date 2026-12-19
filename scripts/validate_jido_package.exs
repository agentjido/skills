defmodule Jido.PackageValidator do
  @root Path.expand("..", __DIR__)
  @jido Path.join(@root, "skills/jido")

  def run do
    errors =
      []
      |> validate_public_surface()
      |> validate_jido_contract()

    case errors do
      [] ->
        IO.puts("Validated Elixir and Jido package structure")

      errors ->
        errors
        |> Enum.reverse()
        |> Enum.each(&IO.puts(:stderr, "ERROR: #{&1}"))

        System.halt(1)
    end
  end

  defp validate_public_surface(errors) do
    skill_files = @root |> Path.join("skills/**/SKILL.md") |> Path.wildcard() |> Enum.sort()

    expected = [
      Path.join(@root, "skills/elixir/SKILL.md"),
      Path.join(@jido, "SKILL.md")
    ]

    require(errors, skill_files == expected, "Elixir and Jido must be the only public skills")
  end

  defp validate_jido_contract(errors) do
    required = ~w(
      agents/openai.yaml
      references/start.md
      references/system.md
      references/actions.md
      references/signals.md
      references/flows.md
      references/author.md
      references/phoenix.md
      references/run.md
      references/composition.md
      references/packages.md
      references/doctor.md
      scripts/doctor.exs
      examples/counter/README.md
      examples/counter/counter.exs
      examples/counter/counter.json
      examples/counter/counter_test.exs
      examples/triage/README.md
      examples/triage/triage.exs
      examples/triage/triage_test.exs
    )

    Enum.reduce(required, errors, fn relative, acc ->
      require(
        acc,
        File.regular?(Path.join(@jido, relative)),
        "missing Jido support file: #{relative}"
      )
    end)
  end

  defp require(errors, true, _message), do: errors
  defp require(errors, false, message), do: [message | errors]
end

Jido.PackageValidator.run()

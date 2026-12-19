ExUnit.start()

defmodule ElixirAssessTest do
  use ExUnit.Case

  setup do
    root =
      Path.join(
        System.tmp_dir!(),
        "elixir-assess-#{System.pid()}-#{System.unique_integer([:positive])}"
      )

    File.mkdir!(root)
    on_exit(fn -> File.rm_rf!(root) end)
    %{tmp_dir: root}
  end

  @script Path.expand("../skills/elixir/scripts/assess.exs", __DIR__)

  defp cli(args),
    do: System.cmd(System.find_executable("elixir"), [@script | args], stderr_to_stdout: true)

  defp assess(root) do
    {json, 0} = cli(["--json", root])
    report = JSON.decode!(json)
    for key <- ~w(configured enforced executed passed), do: assert(report[key] == "unknown")
    Enum.map(report["evidence"], &{&1["kind"], &1["detail"]})
  end

  defp fixture(root, body, workflow) do
    File.write!(Path.join(root, "mix.exs"), "defmodule Demo do\n" <> body <> "\nend")
    dir = Path.join(root, ".github/workflows")
    File.mkdir_p!(dir)
    File.write!(Path.join(dir, "ci.yml"), workflow)
  end

  test "collect literal parts, distinguish advisory commands and preserve files", %{tmp_dir: root} do
    fixture(
      root,
      """
      def project, do: [deps: deps(), aliases: aliases()]
      defp deps, do: [{:credo,"~> 1",only: :dev}] ++ more()
      defp aliases do
        [quality: ["compile --warnings-as-errors", "credo --strict --min-priority higher", "credo --strict --mute-exit-status"]]
      end
      """,
      """
      jobs:
        tests:
          steps:
            - run: mix test --cover
            - run: mix doctor || true
              continue-on-error: true
        shared:
          uses: org/repo/.github/workflows/check.yml@v1
      """
    )

    rows = assess(root)
    assert {"dependency", "credo"} in rows
    assert {"unknown", "dynamic deps"} in rows
    assert {"CI hint run", "test --cover"} in rows
    assert {"CI hint run", "doctor (advisory)"} in rows
    assert {"CI hint", "continue-on-error"} in rows
    assert {"unknown", "shared workflow"} in rows
    assert {"alias \"quality\"", "credo --strict --min-priority higher"} in rows
    assert {"alias \"quality\"", "credo --strict --mute-exit-status (advisory)"} in rows
    assert rows == assess(root)
    assert Enum.sort(File.ls!(root)) == [".github", "mix.exs"]
  end

  test "report policy files as presence only and retain Dialyzer flags", %{tmp_dir: root} do
    fixture(
      root,
      """
      def project, do: [deps: [{:credence, "~> 0.8"}], aliases: [quality: ["dialyzer --list-unused-filters"]]]
      """,
      "- run: mix dialyzer --list-unused-filters"
    )

    files = ~w(.reach.exs .dialyzer_ignore.exs)
    for file <- files, do: File.write!(Path.join(root, file), "raise :unused")
    {json, 0} = cli(["--json", root])
    rows = JSON.decode!(json)["evidence"]

    for file <- files do
      assert %{"source" => file, "kind" => "file", "detail" => "present only"} in rows
    end

    assert Enum.any?(rows, &(&1["kind"] == "dependency" and &1["detail"] == "credence"))
    assert Enum.count(rows, &(&1["detail"] == "dialyzer --list-unused-filters")) == 2
  end

  test "ignore comments, strings, disabled rules and unused helpers", %{tmp_dir: root} do
    fixture(
      root,
      """
      # {:credo,"1"}
      @note "mix doctor"
      def project, do: [description: "mix dialyzer", aliases: [lint: ["cmd echo mix test"]]]
      defp deps, do: [{:reach, "1"}]
      """,
      """
      # run: mix test
      - run: echo "mix credo"
      description: |
        run: mix doctor
      - run: mix compile # --warnings-as-errors
      """
    )

    File.write!(Path.join(root, ".credo.exs"), "%{checks: [{ExSlop.Check, false}]}")
    rows = assess(root)
    assert {"file", "present only"} in rows
    assert {"CI hint run", "compile"} in rows
    assert length(rows) == 4
  end

  test "never evaluate code or follow links", %{tmp_dir: root} do
    marker = Path.join(root, "executed")

    fixture(
      root,
      """
      File.touch!(#{inspect(marker)})
      def project, do: dynamic()
      """,
      ""
    )

    File.ln_s!(Path.join(root, "mix.exs"), Path.join(root, ".github/workflows/link.yaml"))
    rows = assess(root)
    assert {"unknown", "skipped workflow"} in rows
    assert {"unknown", "dynamic or unsupported project syntax"} in rows
    refute File.exists?(marker)
  end

  test "separate matrix commands, folded flags and shell strings", %{tmp_dir: root} do
    fixture(root, "def project, do: []", """
    matrix:
      include:
        - command: mix jido.covenant.align && mix test.contracts
        - command: >-
            mix credo --strict --min-priority higher &&
            mix credo --strict --mute-exit-status &&
            mix dialyzer --list-unused-filters &&
            mix ex_dna --max-clones 0
        - command: >
            mix compile --warnings-as-errors &&
            mix test --seed 0 --warnings-as-errors
        - command: mix test.peer && mix test.load && mix test.bench
        - command: mix test.authoring && mix test.examples
        - command: mix test "x && mix doctor"
    run: |
      echo 'mix test'
      echo "mix doctor"
    """)

    rows = assess(root)
    hints = for {"CI hint command", value} <- rows, do: value

    assert Enum.sort(hints) ==
             Enum.sort([
               "jido.covenant.align",
               "test.contracts",
               "credo --strict --min-priority higher",
               "credo --strict --mute-exit-status (advisory)",
               "dialyzer --list-unused-filters",
               "ex_dna --max-clones 0",
               "compile --warnings-as-errors",
               "test --warnings-as-errors",
               "test.peer",
               "test.load",
               "test.bench",
               "test.authoring",
               "test.examples"
             ])

    assert {"unknown", "inspect command expression"} in rows
    assert {"unknown", "inspect run block"} in rows
  end

  test "contract reports only show presence and linked roots are skipped", %{tmp_dir: root} do
    fixture(root, "def project, do: []", "run: mix test.all")
    for dir <- ~w(config test/contracts), do: File.mkdir_p!(Path.join(root, dir))
    File.write!(Path.join(root, "config/config.exs"), "raise :unused")
    File.write!(Path.join(root, "test/contracts/coverage.json"), ~s({"passed":true}))
    File.ln_s!(Path.join(root, "test/contracts"), Path.join(root, "contracts"))
    {json, 0} = cli(["--json", root])
    report = JSON.decode!(json)
    assert report["passed"] == "unknown"
    rows = report["evidence"]

    for path <- ~w(config/config.exs test/contracts test/contracts/coverage.json) do
      assert Enum.any?(rows, &(&1["source"] == path and &1["detail"] == "present only"))
    end

    refute Enum.any?(rows, &String.starts_with?(&1["source"], "contracts"))
    assert Enum.any?(rows, &(&1["kind"] == "CI hint run" and &1["detail"] == "test.all"))
  end

  test "inventory property directories without reading corpus entries or inferring strictness", %{
    tmp_dir: root
  } do
    fixture(root, "def project, do: []", """
    - run: mix reach.check --arch --smells
    - run: mix reach.check --smells --strict
    """)

    corpus = Path.join(root, "test/property/corpus")
    File.mkdir_p!(corpus)
    {before, 0} = cli(["--json", root])
    File.write!(Path.join(corpus, "sample.json"), "invalid data")
    assert {^before, 0} = cli(["--json", root])
    report = JSON.decode!(before)
    assert report["enforced"] == "unknown"
    rows = report["evidence"]

    for path <- ~w(test/property test/property/corpus) do
      assert %{"kind" => "directory", "source" => path, "detail" => "present only"} in rows
    end

    assert for(%{"kind" => "CI hint run", "detail" => cmd} <- rows, do: cmd) ==
             ["reach.check --arch --smells", "reach.check --smells --strict"]
  end

  test "retain result reuse, scope and environment hints without values", %{tmp_dir: root} do
    fixture(root, "def project, do: []", """
    - run: mix covenant.check
    - run: mix covenant.check --static
    - run: mix covenant.check --no-run
    - run: MIX_ENV=test OTHER=hidden mix quality
    - run: mix test --only hidden
    - run: mix test --exclude=hidden
    - run: mix test test/hidden.exs:21
    - run: MIX_ENV="hidden" mix test
    """)

    {json, 0} = cli(["--json", root])
    refute json =~ "hidden"
    rows = JSON.decode!(json)["evidence"]

    assert Enum.any?(
             rows,
             &(&1["kind"] == "CI hint run (inspect environment)" and &1["detail"] == "quality")
           )

    for detail <- [
          "covenant.check",
          "covenant.check --static",
          "covenant.check --no-run",
          "test --only (inspect scope)",
          "test --exclude (inspect scope)",
          "test (inspect scope)",
          "inspect run expression"
        ] do
      assert Enum.any?(rows, &(&1["detail"] == detail))
    end
  end

  test "invalid root fails, invalid syntax remains unknown", %{tmp_dir: root} do
    assert {_, 2} = cli([root])
    File.write!(Path.join(root, "mix.exs"), "defmodule(")
    assert {output, 0} = cli([root])
    assert output =~ "unknown"
    assert output =~ "syntax"
  end
end

defmodule Day10Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day10.part_one(InputTestFile) == 48_384
  end

  @tag :skip
  test "it can solve part two" do
    assert Day10.part_two(InputTestFile) == nil
  end

  test "it can count a single maze" do
    str = "###################\n#@#...#@....#@....#\n#.#.#.#.###.#.#####\n#...#.#.#.#.#.#...#\n#.#####.#.#.#.#.#.#\n#....S#...#S#...#S#\n###################\n"

    assert str |> Day10.build() |> Day10.count() == 28
  end
end

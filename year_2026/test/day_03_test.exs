defmodule Day03Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day03.part_one(InputTestFile) == 30
  end

  @tag :skip
  test "it can solve part two" do
    assert Day03.part_two(InputTestFile) == nil
  end

  test "it can build pairs" do
    assert Day03.pairs([1, 2, 3]) == [{1, 2}, {1, 3}, {2, 3}]
  end
end

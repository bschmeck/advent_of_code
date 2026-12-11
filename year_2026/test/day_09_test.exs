defmodule Day09Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day09.part_one(InputTestFile) == 290521
  end

  test "it can solve part two" do
    assert Day09.part_two(InputTestFile) == 662985
  end

  test "it can compute cost" do
    assert Day09.cost({{2, 25}, "J"}) == 26338
    assert Day09.cost({{0, 0}, "|"}) == 2
    assert Day09.cost({{5, 12}, "."}) == 0
    assert Day09.cost({{5, 12}, "#"}) == 0
  end
end

defmodule Day07Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day07.part_one(InputTestFile) == {10185, 13797}
  end

  @tag :skip
  test "it can solve part two" do
    assert Day07.part_two(InputTestFile) == nil
  end
end

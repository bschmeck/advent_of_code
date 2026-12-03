defmodule Day02Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day02.part_one(InputTestFile) == 16
  end

  test "it can count" do
    assert Day02.count("obbvb") == 16
    assert Day02.count("roygbv") == 11
    assert Day02.count("vbgyor") == 30
    assert Day02.count("vvvvvv") == 35
  end

  @tag :skip
  test "it can solve part two" do
    assert Day02.part_two(InputTestFile) == nil
  end
end

defmodule Day04Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day04.part_one(InputTestFile) == 16
  end

  @tag :skip
  test "it can solve part two" do
    assert Day04.part_two(InputTestFile) == nil
  end

  test "it can compute the minimum instructions for a barcode" do
    assert Day04.min("rgbrgbrgbr") == 3
    assert Day04.min("?rv") == 2
    assert Day04.min("o??v???y") == 5
    assert Day04.min("??bg?v??") == 4
    assert Day04.min("??b?????") == 1
    assert Day04.min("???") == 1
    assert Day04.min("?yybo??") == 4
  end

  test "it can detect if a barcode is covered by a window" do
    assert Day04.cover?("rgbrgbrgbr", 3)
    assert Day04.cover?("?rv", 2)
    assert Day04.cover?("o??v???y", 5)
    assert Day04.cover?("??bg?v??", 4)
    assert Day04.cover?("??b?????", 1)
    assert Day04.cover?("???", 1)
    assert Day04.cover?("?yybo??", 4)
    assert Day04.cover?("??gyy??", 3)
  end
end

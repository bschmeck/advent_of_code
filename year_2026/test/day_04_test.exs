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

  test "min2" do
    assert Day04.min2("??gyy??") == 3
  end

  test "it can match instructions to a pattern" do
    assert Day04.matches?("rv", "rv")
    assert Day04.matches?("rv", "rvrv")
    assert Day04.matches?("rv", "rvr?")
    assert Day04.matches?("r", "??r???")
    refute Day04.matches?("rg", "rgrv")
    assert Day04.matches?("oyyb", "?yybo??")
    assert Day04.matches?("yyg", "??gyy??")
  end

  test "it can expand operations" do
    assert Day04.expand("r", "?") == ["rr", "or", "yr", "gr", "br", "vr"]
    assert Day04.expand("o", "?") == ["ro", "oo", "yo", "go", "bo", "vo"]
    assert Day04.expand("y", "?") == ["ry", "oy", "yy", "gy", "by", "vy"]
    assert Day04.expand("g", "?") == ["rg", "og", "yg", "gg", "bg", "vg"]
    assert Day04.expand("b", "?") == ["rb", "ob", "yb", "gb", "bb", "vb"]
    assert Day04.expand("v", "?") == ["rv", "ov", "yv", "gv", "bv", "vv"]
    assert Day04.expand("r", "r") == "rr"
    assert Day04.expand("r", "y") == "yr"
  end
end

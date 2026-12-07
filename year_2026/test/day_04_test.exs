defmodule Day04Test do
  use ExUnit.Case, async: true
  @tag :skip
  test "it can solve part one" do
    assert Day04.part_one(InputTestFile) == 16
  end

  @tag :skip
  test "it can solve part two" do
    assert Day04.part_two(InputTestFile) == nil
  end

  test "it can compute the minimum instructions for a barcode" do
    #assert Day04.min("rgbrgbrgbr") == 3
    #assert Day04.min("?rv") == 2
    #assert Day04.min("o??v???y") == 5
    #assert Day04.min("??bg?v??") == 4
    #assert Day04.min("??b?????") == 1
    #assert Day04.min("???") == 1
    assert Day04.min("?yybo??") == 4
  end

  test "it can match instructions to a pattern" do
    assert Day04.matches?("rv", "rv")
    assert Day04.matches?("rv", "rvrv")
    assert Day04.matches?("rv", "rvr?")
    assert Day04.matches?("r", "??r???")
    refute Day04.matches?("rg", "rgrv")
    assert Day04.matches?("oyyb", "?yybo??")
  end

  test "it can expand operations" do
    assert Day04.expand("r", "?") == ["r", "or", "yr", "gr", "br", "vr"]
    assert Day04.expand("o", "?") == ["o", "ro", "yo", "go", "bo", "vo"]
    assert Day04.expand("y", "?") == ["y", "ry", "oy", "gy", "by", "vy"]
    assert Day04.expand("g", "?") == ["g", "rg", "og", "yg", "bg", "vg"]
    assert Day04.expand("b", "?") == ["b", "rb", "ob", "yb", "gb", "vb"]
    assert Day04.expand("v", "?") == ["v", "rv", "ov", "yv", "gv", "bv"]
    assert Day04.expand("r", "r") == "r"
    assert Day04.expand("r", "y") == "yr"
  end
end

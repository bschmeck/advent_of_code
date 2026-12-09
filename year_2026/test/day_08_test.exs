defmodule Day08Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day08.part_one(InputTestFile) == "dceacbed"
  end

  @tag :skip
  test "it can solve part two" do
    assert Day08.part_two(InputTestFile) == nil
  end

  test "it can expand" do
    assert Day08.expand("abcde", 6) == "abcdea"
    assert Day08.expand("abcde", 8) == "abcdeacb"
    assert Day08.expand("abcde", 11) == "abcdeacbedc"
    assert Day08.expand("abcde", 68) == "abcdeacbedccaedebcaecdebcaaccdebcdeaccdebbedeaccdeacbedeaccdceacbedeacc"
  end
end

defmodule Day05Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day05.part_one(InputTestFile) == 4268
  end

  test "it can solve part two" do
    assert Day05.part_two(InputTestFile) == 35332647
  end

  test "it can build a function that appends" do
    assert Day05.append(5).(0) == 5
    assert Day05.append(3).(3) == 33
    assert Day05.append(3).(1234) == 1234
  end

  test "it can build a function that can multiply" do
    assert Day05.mult(11).(0) == 0
    assert Day05.mult(11).(123) == 1353
    assert Day05.mult(2).(8192) == 8192
  end

  test "it can build a function that can divide" do
    assert Day05.divide(7).(118) == 16
    assert Day05.divide(7).(16) == 2
  end

  test "it can build a function to replace" do
    assert Day05.replace(1, 8).(101) == 808
    assert Day05.replace(0, 8).(0) == 8
  end

  test "it can build a function to convert to octal" do
    assert Day05.octal().(123) == 173
    assert Day05.octal().(173) == 255
    assert Day05.octal().(9999) == 9999
  end

  test "it can build a function to remove digits" do
    assert Day05.backspace().(26) == 2
    assert Day05.backspace().(2) == 0
  end
end

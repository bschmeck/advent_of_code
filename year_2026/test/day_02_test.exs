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

  test "it can compute max distance" do
    assert Day02.max("rybryb") == 32
    assert Day02.max("vrvbvg") == 33
    assert Day02.max("groovyyoyo") == 55
    assert Day02.max("roygbvroygbvroygbv") == 103
  end
end

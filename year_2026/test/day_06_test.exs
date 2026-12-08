defmodule Day06Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day06.part_one(InputTestFile) == "6"
  end

  test "it can solve part two" do
    assert Day06.part_two(InputTestFile, {11, 20}, {10, 22}, {12, 20}, "7") == {12, 22}
  end

  test "it can wire lights" do
    lights = Day06.wire("7-8", %{})
    assert Map.get(lights, "7") == MapSet.new(["8"])
    assert Map.get(lights, "8") == MapSet.new(["7"])
  end

  test "it can wire multiple lights" do
    lights = Day06.wire("6-9,8", %{})
    assert Map.get(lights, "6") == MapSet.new(["8", "9"])
    assert Map.get(lights, "8") == MapSet.new(["6"])
    assert Map.get(lights, "9") == MapSet.new(["6"])
  end
end

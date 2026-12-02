defmodule Day10Test do
  use ExUnit.Case, async: true

  test "it can solve part one" do
    assert Day10.part_one(InputTestFile) == 7
  end

  test "it can solve part two" do
    assert Day10.part_two(InputTestFile) == 33
  end

  test "it can parse a machine line" do
    machine = Day10.Machine.parse("[.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}")

    assert machine.lights == 6
    assert machine.switches == [[1, 3], [2, 3], [0, 2], [0, 1], [3], [2]]
    assert machine.joltages == [3, 5, 4, 7]
  end

  test "it can parse lights into numbers" do
    assert Day10.Machine.parse_lights("[.##.]") == 6
    assert Day10.Machine.parse_lights("[...#.]") == 8
  end

  test "it can parse a single switch" do
    assert Day10.Machine.parse_switch("(1,3)") == [1, 3]
  end

  test "it can count flips" do
    assert Day10.count_flips(%Day10.Machine{lights: 6, switches: [[3], [1, 3], [2], [2, 3], [0, 2], [0, 1]]}) == 2
  end

  test "it can decrease joltages" do
    assert Day10.decrease_joltages([3, 5, 4, 7], [3], 1) == [3, 5, 4, 6]
    assert Day10.decrease_joltages([3, 5, 4, 7], [1,3], 1) == [3, 4, 4, 6]
  end

  test "it finds the smallest value and its index" do
    assert Day10.min_joltage([7, 5, 12, 7, 2]) == {2, 4}
    assert Day10.min_joltage([7, 5, 0, 7, 2]) == {2, 4}
    assert Day10.min_joltage([7, 1, 0, 7, 2]) == {1, 1}
    assert Day10.min_joltage([0, 11, 10, 7, 12]) == {7, 3}
  end
end

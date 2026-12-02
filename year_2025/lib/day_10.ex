defmodule Day10 do
  import Bitwise

  defmodule Machine do
    defstruct [:lights, :switches, :joltages]

    def parse(line) do
      [lights | rest] = String.split(line, " ")
      [joltages | switches] = Enum.reverse(rest)

      %__MODULE__{lights: parse_lights(lights), switches: parse_switches(switches), joltages: parse_joltages(joltages)}
    end

    def parse_lights(lights) do
      lights
      |> String.split("", trim: true)
      |> Enum.map(fn
        "[" -> ""
        "]" -> ""
        "." -> "0"
        "#" -> "1"
      end)
      |> Enum.reverse()
      |> Enum.join()
      |> String.to_integer(2)
    end

    def parse_switches(raw), do: raw |> Enum.map(&parse_switch/1) |> Enum.sort_by(&Enum.count/1) |> Enum.reverse()

    def parse_switch(raw) do
      raw
      |> String.replace_leading("(", "")
      |> String.replace_trailing(")", "")
      |> String.split(",")
      |> Enum.map(&String.to_integer/1)
    end

    def parse_joltages(raw) do
      raw
      |> String.replace_leading("{", "")
      |> String.replace_trailing("}", "")
      |> String.split(",")
      |> Enum.map(&String.to_integer/1)
    end
  end

  def part_one(input \\ InputFile) do
    input.contents_of(10, :stream)
    |> Enum.map(&Machine.parse/1)
    |> Enum.map(&count_flips/1)
    |> Enum.sum()
  end

  def part_two(input \\ InputFile) do
    input.contents_of(10, :stream)
    |> Enum.map(&Machine.parse/1)
    |> Enum.take(1)
    |> Enum.map(&count_joltages/1)
    |> Enum.sum()
  end

  def count_flips(%Machine{lights: goal, switches: switches}) do
    switches = switches
    |> Enum.map(fn l -> l |> Enum.map(&(1 <<< &1)) |> Enum.reduce(&bor/2) end)

    count_flips(goal, switches, 0, [0], MapSet.new([0]))
  end

  def count_flips(goal, switches, flips, current, seen) do
    flipped = current
    |> Enum.flat_map(fn state -> Stream.cycle([state]) |> Enum.zip(switches) end)
    |> Enum.map(fn {x, y} -> bxor(x, y) end)
    |> Enum.into(MapSet.new())
    |> MapSet.difference(seen)

    if MapSet.member?(flipped, goal), do: flips + 1, else: count_flips(goal, switches, flips + 1, flipped, MapSet.union(flipped, seen))
  end

  def count_joltages(%Machine{joltages: joltages, switches: switches}), do: count_joltages(joltages, Enum.map(switches, &MapSet.new/1), 0, MapSet.new())
  def count_joltages(joltages, switches, presses, exclude) do
    if Enum.all?(joltages, &(&1 == 0)), do: presses, else: do_count_joltages(joltages, switches, presses, exclude)
  end

  def do_count_joltages(joltages, switches, presses, exclude) do
    {joltage, index} = min_joltage(joltages)
    options = Enum.filter(switches, fn s -> MapSet.member?(s, index) && MapSet.disjoint?(exclude, s) end) |> IO.inspect

    joltages
    |> IO.inspect()
    |> decrease_joltages([], joltage)
    #|> count_joltages(switches, presses + joltage, MapSet.put(exclude, index))
  end

  def decrease_joltages(joltages, switches, n) do
    Enum.reduce(switches, joltages, fn switch, state -> List.update_at(state, switch, &(&1 - n)) end)
  end

  def min_joltage(joltages), do: min_joltage(joltages, 0)
  def min_joltage([0 | joltages], i), do: min_joltage(joltages, i + 1)
  def min_joltage(joltages, i), do: min_joltage(tl(joltages), hd(joltages), i, i + 1)
  def min_joltage([], min_joltage, min_index, _i), do: {min_joltage, min_index}
  def min_joltage([0 | rest], min_joltage, min_index, i), do: min_joltage(rest, min_joltage, min_index, i + 1)
  def min_joltage([joltage | rest], min_joltage, min_index, i) when joltage > min_joltage, do: min_joltage(rest, min_joltage, min_index, i + 1)
  def min_joltage([joltage | rest], _min_joltage, _min_index, i), do: min_joltage(rest, joltage, i, i + 1)
end

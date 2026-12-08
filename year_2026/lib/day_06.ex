defmodule Day06 do
  def part_one(input \\ InputFile) do
    input.contents_of(6, :stream)
    |> Enum.reduce(%{}, fn line, lights -> wire(line, lights) end)
    |> find_center()
  end

  def part_two(_input \\ InputFile) do

  end

  def find_center(map) do
    case map_size(map) do
      1 -> map |> Map.keys() |> hd()
      _ ->
        max = map |> Map.values() |> Enum.map(&MapSet.size/1) |> Enum.max()
        core = Map.filter(map, fn {_id, set} -> MapSet.size(set) == max end)
        kept = core |> Map.keys() |> MapSet.new()
        core
        |> Enum.map(fn {id, set} -> {id, MapSet.intersection(set, kept)} end)
        |> Enum.into(%{})
        |> find_center()
    end
  end

  def wire(str, state) do
    [a, b] = String.split(str, "-")

    String.split(b, ",")
    |> Enum.map(fn l -> {a, l} end)
    |> Enum.reduce(state, fn {x, y}, map ->
      map
      |> connect(x, y)
      |> connect(y, x)
    end)
  end

  def connect(map, a, b) do
    Map.update(map, a, MapSet.new([b]), fn s -> MapSet.put(s, b) end)
  end
end

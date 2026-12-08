defmodule Day06 do
  def part_one(input \\ InputFile) do
    input.contents_of(6, :stream)
    |> Enum.reduce(%{}, fn line, lights -> wire(line, lights) end)
    |> find_center()
  end

  def part_two(input \\ InputFile, pt1 \\ {47, 30}, pt2 \\ {29, 59}, pt3 \\ {56, 35}, dest \\ "2026") do
    input.contents_of(6, :stream)
    |> Enum.reduce(%{}, fn line, lights -> wire(line, lights) end)
    |> locate(dest, pt1, pt2, pt3)
    |> MapSet.to_list()
    |> Kernel.hd()
  end

  def locate(map, id, pt1, pt2, pt3) do
    map
    |> distances([id], %{id => 0}, 0, 0, 0)
    |> Enum.zip([pt1, pt2, pt3])
    |> Enum.map(fn {delta, {x, y}} ->
      (for x <- 0..delta, do: [{x, delta - x}, {-x, delta - x}, {x, x - delta}, {-x, x - delta}])
      |> List.flatten
      |> Enum.uniq
      |> Enum.map(fn {dx, dy} -> {x + dx, y + dy} end)
      |> MapSet.new()
    end)
    |> Enum.reduce(&MapSet.intersection/2)
  end

  def distances(_map, _ids, _seen, d1, d2, d3) when d1 > 0 and d2 > 0 and d3 > 0, do: [d1, d2, d3]
  def distances(map, ids, seen, _d1, _d2, _d3) do
    new_seen = ids |> Enum.reduce(seen, fn id, d ->
      prev = Map.get(d, id)
      map
      |> Map.get(id)
      |> Enum.map(fn conn -> {conn, prev + 1} end)
      |> Enum.into(%{})
      |> Map.merge(d, fn _k, v1, v2 -> Enum.min([v1, v2]) end)
    end)

    new_ids = Enum.flat_map(ids, fn id -> Map.get(map, id) |> MapSet.to_list() end) |> MapSet.new() |> MapSet.difference(MapSet.new(Map.keys(seen)))
    distances(map, new_ids, new_seen, Map.get(new_seen, "1", 0), Map.get(new_seen, "2", 0), Map.get(new_seen, "3", 0))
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

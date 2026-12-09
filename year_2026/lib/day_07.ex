defmodule Day07 do
  def part_one(input \\ InputFile) do
    ops = input.contents_of(7, :stream)
    |> Enum.map(&parse_line/1)
    |> Enum.into(%{})

    resolve(Map.get(ops, "SHOVEL"), ops)
  end

  def part_two(_input \\ InputFile) do

  end

  def resolve({x, y}, _ops) when is_integer(x) and is_integer(y), do: {x, y}
  def resolve({:move, [{x, y}, {dx, dy}]}, _ops), do: {x + dx, y + dy}
  def resolve({:move, [key, delta]}, ops) do
    point = resolve(Map.get(ops, key), ops)
    resolve({:move, [point, delta]}, ops)
  end
  def resolve({:between, [{x1, y1}, {x2, y2}]}, _ops), do: {div(x1 + x2, 2), div(y1 + y2, 2)}
  def resolve({:between, [{x1, y1}, keyB]}, ops) do
    point = resolve(Map.get(ops, keyB), ops)
    resolve({:between, [{x1, y1}, point]}, ops)
  end
  def resolve({:between, [keyA, keyB]}, ops) do
    point = resolve(Map.get(ops, keyA), ops)
    resolve({:between, [point, keyB]}, ops)
  end

  def parse_line(str) do
    [key, loc] = String.split(str, " is ")
    {key, parse_loc(loc)}
  end

  def parse_loc("at "<>coords), do: parse_coords(coords)
  def parse_loc("between "<>keys), do: {:between, String.split(keys, " and ")}
  def parse_loc(str) do
    [coords, key] = String.split(str, " from ")
    {:move, [key, parse_coords(coords)]}
  end

  def parse_coords(raw), do: raw |> String.split(",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()
end

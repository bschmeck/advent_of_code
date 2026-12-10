defmodule Day07 do
  def part_one(input \\ InputFile) do
    ops = input.contents_of(7, :stream)
    |> Enum.map(&parse_line/1)
    |> Enum.into(%{})

    resolve(Map.get(ops, "SHOVEL"), ops, %{})
  end

  def part_two(input \\ InputFile) do
    # key = "SCH"

    # ops = input.contents_of(7, :stream)
    # |> Enum.map(&parse_line/1)
    # |> Enum.filter(fn
    #   {^key, _} -> true
    #   {_, {:move, [^key, _]}} -> true
    #   {_, {:between, [^key, _]}} -> true
    #   {_, {:between, [_, ^key]}} -> true
    #   _ -> false
    # end)

    {known, unknown} = input.contents_of(7, :stream)
    |> Enum.map(&parse_line/1)
    |> Enum.split_with(fn
      {_, {:is, _}} -> true
      _ -> false
    end)

    known = Enum.map(known, fn {key, {:is, pt}} -> {key, pt} end) |> Enum.into(%{})
    {known, _unknown} = reduce(known, unknown, [], Enum.count(known))
    Map.get(known, "X") |> IO.inspect
    Map.get(known, "QJWK") |> IO.inspect
    Map.get(known, "KFN") |> IO.inspect
    Map.get(known, "QGF") |> IO.inspect
    Map.get(known, "WQMJCP") |> IO.inspect
    Map.get(known, "QMQ") |> IO.inspect
    Map.get(known, "SCH") |> IO.inspect
  end

  def reduce(known, [], rem, sz) do
    case Enum.count(known) do
      ^sz -> {known, rem}
      grown ->
        IO.inspect(grown)
        reduce(known, rem, [], grown)
    end
  end
  def reduce(known, [{key, {:move, [from, {dx, dy}]}}=op | unknown], rem, sz) do
    case Map.get(known, from) do
      nil ->
        case Map.get(known, key) do
          nil -> reduce(known, unknown, [op | rem], sz)
          {x, y} -> reduce(Map.put(known, from, {x - dx, y - dy}), unknown, rem, sz)
          end
      {x, y} -> reduce(Map.put(known, key, {x + dx, y + dy}), unknown, rem, sz)
    end
  end
  def reduce(known, [{key, {:between, [a, b]}}=op | unknown], rem, sz) do
    case {Map.get(known, a), Map.get(known, b)} do
      {nil, _} -> reduce(known, unknown, [op | rem], sz)
      {_, nil} -> reduce(known, unknown, [op | rem], sz)
      {{x1, y1}, {x2, y2}} -> reduce(Map.put(known, key, {div(x1 + x2, 2), div(y1 + y2, 2)}), unknown, rem, sz)
    end
  end

  def lookup(ops, aliases, key) do
    canon = Map.get(aliases, key, key)
    Map.get(ops, canon)
  end

  def resolve({:is, pt}, _ops, _aliases), do: pt
  def resolve({:move, [{x, y}, {dx, dy}]}, _ops, _aliases), do: {x + dx, y + dy}
  def resolve({:move, [key, delta]}, ops, aliases) do
    point = resolve(lookup(ops, aliases, key), ops, aliases)
    resolve({:move, [point, delta]}, ops, aliases)
  end
  def resolve({:between, [{x1, y1}, {x2, y2}]}, _ops, _aliases), do: {div(x1 + x2, 2), div(y1 + y2, 2)}
  def resolve({:between, [{x1, y1}, keyB]}, ops, aliases) do
    point = resolve(lookup(ops, aliases, keyB), ops, aliases)
    resolve({:between, [{x1, y1}, point]}, ops, aliases)
  end
  def resolve({:between, [keyA, keyB]}, ops, aliases) do
    point = resolve(lookup(ops, aliases, keyA), ops, aliases)
    resolve({:between, [point, keyB]}, ops, aliases)
  end

  def parse_line(str) do
    [key, loc] = String.split(str, " is ")
    {key, parse_loc(loc)}
  end

  def parse_loc("at "<>coords), do: {:is, parse_coords(coords)}
  def parse_loc("between "<>keys), do: {:between, String.split(keys, " and ") |> Enum.sort()}
  def parse_loc(str) do
    [coords, key] = String.split(str, " from ")
    {:move, [key, parse_coords(coords)]}
  end

  def parse_coords(raw), do: raw |> String.split(",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()
end

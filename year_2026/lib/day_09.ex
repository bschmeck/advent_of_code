defmodule Day09 do
  def part_one(input \\ InputFile) do
    input.contents_of(9, :stream)
    |> Grid.build(fn line -> String.split(line, "", trim: true) end)
    |> deduce()
    |> score()
  end

  def part_two(input \\ InputFile) do
    input.contents_of(9, :stream)
    |> Grid.build(fn line -> String.split(line, "", trim: true) end)
    |> deduce()
    |> option_count()
    #|> Enum.product()
  end

  def option_count(grid) do
    grid.map
    |> Enum.filter(fn {_, v} -> v == "." end)
    |> Enum.map(fn {{x, y}, _} ->
      adj = [{-1, 0}, {0, -1}, {1, 0}, {0, 1}]
      |> Enum.map(fn {dx, dy} -> Grid.at(grid, {x + dx, y + dy}) end)
      |> shapes()
      #|> Enum.count()
    end)
  end

  def score(%Grid{map: map}) do
    map
    |> Enum.map(&cost(&1))
    |> Enum.sum()
  end

  def cost({{x, y}, "|"}), do: factor(x, y, 2)
  def cost({{x, y}, "-"}), do: factor(x, y, 3)
  def cost({{x, y}, "F"}), do: factor(x, y, 5)
  def cost({{x, y}, "7"}), do: factor(x, y, 7)
  def cost({{x, y}, "L"}), do: factor(x, y, 11)
  def cost({{x, y}, "J"}), do: factor(x, y, 13)
  def cost(_), do: 0

  def factor(x, y, base), do: base * (1 + 1_000 * x + y)

  def deduce(grid) do
    locs = grid.map |> Enum.filter(fn {_, v} -> v == "." end) |> Enum.map(fn {k, _} -> k end)
    deduce(grid, locs, MapSet.new())
  end
  def deduce(grid, [], next) do
    if MapSet.size(next) == 0 do
      grid
    else
      deduce(grid, MapSet.to_list(next), MapSet.new())
    end
  end
  def deduce(grid, [{x, y} | locs], next) do
    next = MapSet.delete(next, {x, y})

    adj = [{-1, 0}, {0, -1}, {1, 0}, {0, 1}]
    |> Enum.map(fn {dx, dy} -> Grid.at(grid, {x + dx, y + dy}) end)

    case shapes(adj) do
      [s] ->
        next = [{-1, 0}, {0, -1}, {1, 0}, {0, 1}]
        |> Enum.map(fn {dx, dy} -> {x + dx, y + dy} end)
        |> Enum.filter(fn pt -> Grid.at(grid, pt) == "." end)
        |> MapSet.new()
        |> MapSet.union(next)

        grid = %Grid{grid | map: Map.put(grid.map, {x, y}, s)}
        deduce(grid, locs, next)
      _ -> deduce(grid, locs, next)
    end
  end

  defguard avail_l(ch) when ch == "F" or ch == "L" or ch == "-"
  defguard avail_u(ch) when ch == "F" or ch == "7" or ch == "|"
  defguard avail_r(ch) when ch == "J" or ch == "7" or ch == "-"
  defguard avail_d(ch) when ch == "J" or ch == "L" or ch == "|"

  def open_l(ch), do: ch == "." or ch == "F" or ch == "L" or ch == "-"
  def open_u(ch), do: ch == "." or ch == "F" or ch == "7" or ch == "|"
  def open_r(ch), do: ch == "." or ch == "J" or ch == "7" or ch == "-"
  def open_d(ch), do: ch == "." or ch == "J" or ch == "L" or ch == "|"

  def shapes([l, u, _r, _d]) when avail_l(l) and avail_u(u), do: ["J"]
  def shapes([l, _u, r, _d]) when avail_l(l) and avail_r(r), do: ["-"]
  def shapes([l, _u, _r, d]) when avail_l(l) and avail_d(d), do: ["7"]
  def shapes([_l, u, r, _d]) when avail_u(u) and avail_r(r), do: ["L"]
  def shapes([_l, u, _r, d]) when avail_u(u) and avail_d(d), do: ["|"]
  def shapes([_l, _u, r, d]) when avail_r(r) and avail_d(d), do: ["F"]
  def shapes([l, u, r, d]) do
    [
      shape("J", open_l(l), open_u(u)),
      shape("-", open_l(l), open_r(r)),
      shape("7", open_l(l), open_d(d)),
      shape("L", open_u(u), open_r(r)),
      shape("|", open_u(u), open_d(d)),
      shape("F", open_r(r), open_d(d))
    ]
    |> Enum.filter(&(&1))
  end

  def shape(s, true, true), do: s
  def shape(_, _, _), do: nil
end

defmodule Day10 do
  def part_one(input \\ InputFile) do
    input.contents_of(10)
    |> String.split("\n\n")
    |> Enum.map(&build/1)
    |> Enum.map(fn grid -> count(grid, &walk/2) end)
    |> Enum.product()
  end

  def part_two(input \\ InputFile) do
    input.contents_of(10)
    |> String.split("\n\n")
    |> Enum.map(&build/1)
    |> Enum.map(fn grid -> count(grid, &broadcast/2) end)
    |> Enum.product()
  end

  def build(str) do
    str
    |> String.split("\n")
    |> Grid.build(fn row -> String.split(row, "", trim: true) end)
  end

  def count(grid, func) do
    grid.map
    |> Enum.filter(fn {_pt, val} -> val == "S" end)
    |> Enum.map(fn {pt, _val} -> pt end)
    |> func.(grid)
    |> Enum.sum()
  end

  def broadcast(locs, grid), do: 12

  def walk(locs, grid), do: walk(locs, grid, 0, [], [])
  def walk([], _grid, _n, [], final), do: final
  def walk([], grid, n, adj, final), do: walk(adj, grid, n + 1, [], final)
  def walk([pt | rest], grid, n, adj, final) do
    case Grid.at(grid, pt) do
      "@" -> walk(rest, grid, n, adj, [n | final])
      val when val == "." or val == "S" ->
        grid = Grid.update(grid, pt, n)
        adj = adj ++ adjacent(pt)
        walk(rest, grid, n, adj, final)
      _ -> walk(rest, grid, n, adj, final)
    end
  end

  def adjacent({x, y}), do: [{0, 1}, {0, -1}, {1, 0}, {-1, 0}] |> Enum.map(fn {dx, dy} -> {x + dx, y + dy} end)
end

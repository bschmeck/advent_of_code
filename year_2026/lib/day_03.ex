defmodule Day03 do
  def part_one(input \\ InputFile) do
    grid = input.contents_of(3, :stream)
    |> Enum.map(&(String.split(&1, "", trim: true)))
    |> Grid.build()

    for(y <- 0..grid.height-1, do: possibles(grid, y))
    |> List.flatten()
    |> Enum.count(fn {a, b} -> square?(grid, a, b) end)
  end

  def part_two(input \\ InputFile) do
    grid = input.contents_of(3, :stream)
    |> Enum.map(&(String.split(&1, "", trim: true)))
    |> Grid.build()

    Enum.filter(grid.map, fn {_pt, v} -> v == "#" end)
    |> Enum.map(fn {pt, _v} -> pt end)
    |> Enum.sort()
    |> pairs()
    |> Enum.filter(fn {{x1, y1}, {x2, y2}} -> x1 < x2 && y1 <= y2 end)
    |> Enum.count(fn {a, b} -> square?(grid, a, b) end)
  end

  def possibles(grid, row) do
    grid
    |> Grid.row(row)
    |> Enum.filter(fn pt -> Grid.at(grid, pt) == "#" end)
    |> pairs()
  end

  def pairs([]), do: []
  def pairs(locs), do: pairs(locs, [])
  defp pairs([_elt], res), do: Enum.reverse(res)
  defp pairs([elt | rest], res), do: pairs(elt, rest, [], res)
  defp pairs(_elt, [], acc, res), do: pairs(Enum.reverse(acc), res)
  defp pairs(elt, [p | rest], acc, res), do: pairs(elt, rest, [p | acc], [{elt, p} | res])

  defp square?(grid, {x1, y1}, {x2, y2}) do
    dx = x2 - x1
    dy = y2 - y1
    Grid.at(grid, {x1 - dy, y1 + dx}) == "#" && Grid.at(grid, {x2 - dy, y2 + dx}) == "#"
  end
end

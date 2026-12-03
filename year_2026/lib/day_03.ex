defmodule Day03 do
  def part_one(input \\ InputFile) do
    grid = input.contents_of(3, :stream)
    |> Enum.map(&(String.split(&1, "", trim: true)))
    |> Grid.build()

    for(y <- 0..grid.height-1, do: possibles(grid, y))
    |> List.flatten()
    |> Enum.count(fn {pt, size} -> square?(grid, pt, size) end)
  end

  def part_two(_input \\ InputFile) do

  end

  def possibles(grid, row) do
    grid
    |> Grid.row(row)
    |> Enum.filter(fn pt -> Grid.at(grid, pt) == "#" end)
    |> pairs()
    |> Enum.map(fn {{x, y}, {x2, y}} -> {{x, y}, x2 - x} end)
  end

  def pairs([]), do: []
  def pairs(locs), do: pairs(locs, [])
  defp pairs([_elt], res), do: Enum.reverse(res)
  defp pairs([elt | rest], res), do: pairs(elt, rest, [], res)
  defp pairs(_elt, [], acc, res), do: pairs(Enum.reverse(acc), res)
  defp pairs(elt, [p | rest], acc, res), do: pairs(elt, rest, [p | acc], [{elt, p} | res])

  defp square?(grid, {x, y}, size) do
    Grid.at(grid, {x, y + size}) == "#" && Grid.at(grid, {x + size, y + size}) == "#"
  end
end

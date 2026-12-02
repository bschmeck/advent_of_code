defmodule Day01 do
  def part_one(input \\ InputFile) do
    input.contents_of(1, :stream)
    |> Enum.map(&String.to_integer/1)
    |> Enum.reduce(%{}, fn i, map -> Map.update(map, i, 1, &(&1 + 1)) end)
    |> Enum.into([])
    |> Enum.sort_by(fn {_, a} -> -a end)
    |> Enum.take(3)
    |> Enum.map(fn {n, _} -> n end)
    |> Enum.reduce(&Kernel.*/2)
  end

  def part_two(input \\ InputFile) do
    input.contents_of(1, :stream)
    |> Enum.map(&String.to_integer/1)
    |> Enum.reduce(%{}, fn i, map -> Map.update(map, i, 1, &(&1 + 1)) end)
    |> Enum.into([])
    |> Enum.sort_by(fn {_, a} -> a end)
    |> Enum.take(3)
    |> Enum.map(fn {n, _} -> n end)
    |> Enum.reduce(&Kernel.*/2)
  end
end

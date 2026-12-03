defmodule Day02 do
  def part_one(input \\ InputFile) do
    input.contents_of(2)
    |> String.trim_trailing()
    |> count()
  end

  def part_two(input \\ InputFile) do
    input.contents_of(2)
    |> String.trim_trailing()
    |> max()
  end

  def count(program) do
    program
    |> String.split("", trim: true)
    |> Enum.map(&translate/1)
    |> List.insert_at(0, 0)
    |> Enum.chunk_every(2, 1, :discard)
    |> Enum.map(&distance/1)
    |> Enum.reduce(&Kernel.+/2)
  end

  def max(program) do
    program
    |> String.split("", trim: true)
    |> Enum.sort_by(fn c -> distance([0, translate(c)]) end, :desc)
    |> Enum.join()
    |> count()
  end

  defp distance([a, b]) when a < b, do: b - a
  defp distance([a, b]), do: 6 - a + b

  defp translate("r"), do: 0
  defp translate("o"), do: 1
  defp translate("y"), do: 2
  defp translate("g"), do: 3
  defp translate("b"), do: 4
  defp translate("v"), do: 5
end

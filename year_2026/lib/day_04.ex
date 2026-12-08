defmodule Day04 do
  def part_one(input \\ InputFile) do
    input.contents_of(4, :stream)
    |> Enum.map(&min(&1))
    |> Enum.reduce(&Kernel.+/2)
  end

  def part_two(input \\ InputFile) do
    input.contents_of(4, :stream)
    |> Enum.join()
    |> min()
  end

  def min(barcode) do
    chars = String.split(barcode, "", trim: true)
    (1..Enum.count(chars))
    |> Enum.find(fn n -> cover?(chars, n) end)
  end

  def cover?(chars, n) when is_binary(chars), do: cover?(String.split(chars, "", trim: true), n)
  def cover?(chars, n) do
    extra = for _ <- (1..n), do: "?"
    chars
    |> Enum.chunk_every(n, n, extra)
    |> Enum.zip()
    |> Enum.map(fn t -> t |> Tuple.to_list() |> Enum.uniq() end)
    |> Enum.all?(fn
      [_] -> true
      ["?", _] -> true
      [_, "?"] -> true
      _ -> false
    end)
  end
end

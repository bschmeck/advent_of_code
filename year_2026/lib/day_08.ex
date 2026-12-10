defmodule Day08 do
  def part_one(input \\ InputFile) do
    [seed, start, len] = input.contents_of(8, :stream)
    |> Enum.map(&String.trim/1)
    |> Enum.map(&String.split(&1, ": "))
    |> Enum.map(fn [_, val] -> val end)

    start = String.to_integer(start)
    len = String.to_integer(len)
    seed
    |> expand(start + len)
    |> String.slice(start - 1, len)
  end

  def part_two(input \\ InputFile) do
    [seed, start, len] = input.contents_of(8, :stream)
    |> Enum.map(&String.trim/1)
    |> Enum.map(&String.split(&1, ": "))
    |> Enum.map(fn [_, val] -> val end)

    _seed = seed
    _start = String.to_integer(start) + 100_000_000_000_000
    _len = String.to_integer(len)

  end

  def expand(str, len), do: expand(String.split(str, "", trim: true), [], 0, len) |> Enum.join()
  def expand(chars, prefix, n, len) do
    case (Enum.count(prefix) + Enum.count(chars)) do
      c when c >= len -> Enum.reverse(prefix) ++ chars
      _ ->
        [ch | rest] = chars
        suffix = [ch | Enum.take(rest, n)] |> Enum.reverse()
        expand(rest ++ suffix, [ch | prefix], n + 1, len)
    end
  end
end

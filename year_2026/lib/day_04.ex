defmodule Day04 do
  def part_one(input \\ InputFile) do
    coverage = input.contents_of(4, :stream)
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
  def min2(barcode) do
    split = String.split(barcode, "", trim: true)
    opts = [""]

    res = build(opts, split, barcode) |> String.reverse()

    String.length(res)
  end

  def build(opts, [op | rest], barcode) do
    opts = opts |> Enum.map(&(expand(&1, op))) |> List.flatten()
    pattern = Enum.find(opts, fn o ->
      o |> String.reverse() |> matches?(barcode)
    end)

    if pattern do
      pattern
    else
      build(opts, rest, barcode)
    end
  end

  # def expand("r"<>_=opts, "?"), do: [opts, "o"<>opts, "y"<>opts, "g"<>opts, "b"<>opts, "v"<>opts]
  # def expand("o"<>_=opts, "?"), do: [opts, "r"<>opts, "y"<>opts, "g"<>opts, "b"<>opts, "v"<>opts]
  # def expand("y"<>_=opts, "?"), do: [opts, "r"<>opts, "o"<>opts, "g"<>opts, "b"<>opts, "v"<>opts]
  # def expand("g"<>_=opts, "?"), do: [opts, "r"<>opts, "o"<>opts, "y"<>opts, "b"<>opts, "v"<>opts]
  # def expand("b"<>_=opts, "?"), do: [opts, "r"<>opts, "o"<>opts, "y"<>opts, "g"<>opts, "v"<>opts]
  # def expand("v"<>_=opts, "?"), do: [opts, "r"<>opts, "o"<>opts, "y"<>opts, "g"<>opts, "b"<>opts]
  def expand("", "?"), do: ["r", "o", "y", "g", "b", "v"]
  def expand("", op), do: [op]
  def expand(opts, "?"), do: ["r"<>opts, "o"<>opts, "y"<>opts, "g"<>opts, "b"<>opts, "v"<>opts]
  def expand(opts, ch), do: ch<>opts
  #   case opts do
  #     ^ch<>_ -> opts
  #     _ -> ch<>opts
  #   end
  # end

  def matches?(instr, str), do: matches?(String.split(instr, "", trim: true), [], String.split(str, "", trim: true))
  def matches?(_instr, _rest, []), do: true
  def matches?([], rest, str), do: matches?(Enum.reverse(rest), [], str)
  def matches?([op | instr], rest, [op | str]), do: matches?(instr, [op | rest], str)
  def matches?([op | instr], rest, ["?" | str]), do: matches?(instr, [op | rest], str)
  def matches?(_instr, _rest, _str), do: false
end

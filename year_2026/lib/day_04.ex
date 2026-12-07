defmodule Day04 do
  def part_one(input \\ InputFile) do
    input.contents_of(4, :stream)
    |> Enum.map(&min(&1))
    |> Enum.reduce(&Kernel.+/2)
  end

  def part_two(_input \\ InputFile) do

  end

  def min(str) do
    barcode = String.split(str, "", trim: true)
    build([""], barcode)
  end

  def build(opts, ["?" | rest]) do

  end

  def expand("r"<>_=opts, "?"), do: [opts, "o"<>opts, "y"<>opts, "g"<>opts, "b"<>opts, "v"<>opts]
  def expand("o"<>_=opts, "?"), do: [opts, "r"<>opts, "y"<>opts, "g"<>opts, "b"<>opts, "v"<>opts]
  def expand("y"<>_=opts, "?"), do: [opts, "r"<>opts, "o"<>opts, "g"<>opts, "b"<>opts, "v"<>opts]
  def expand("g"<>_=opts, "?"), do: [opts, "r"<>opts, "o"<>opts, "y"<>opts, "b"<>opts, "v"<>opts]
  def expand("b"<>_=opts, "?"), do: [opts, "r"<>opts, "o"<>opts, "y"<>opts, "g"<>opts, "v"<>opts]
  def expand("v"<>_=opts, "?"), do: [opts, "r"<>opts, "o"<>opts, "y"<>opts, "g"<>opts, "b"<>opts]
  #def expand(op<>_=opts, op), do: opts
  def expand(opts, ch), do: ch<>opts

  def match?(instr, str), do: match?(String.split(instr, "", trim: true), [], String.split(str, "", trim: true))
  def match?(_instr, _rest, []), do: true
  def match?([], rest, str), do: match?(Enum.reverse(rest), [], str)
  def match?([op | instr], rest, [op | str]), do: match?(instr, [op | rest], str)
  def match?([op | instr], rest, ["?" | str]), do: match?(instr, [op | rest], str)
  def match?(_instr, _rest, _str), do: false

end

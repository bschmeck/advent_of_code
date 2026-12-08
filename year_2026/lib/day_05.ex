defmodule Day05 do
  def part_one(input \\ InputFile) do
    input.contents_of(5)
    |> String.trim()
    |> String.split(" ")
    |> Enum.map(&(String.trim(&1, "[")))
    |> Enum.map(&(String.trim(&1, "]")))
    |> Enum.map(&parse_op/1)
    |> permute()
    |> Enum.uniq()
    |> Enum.reduce(&Kernel.+/2)
  end

  def part_two(input \\ InputFile) do
    input.contents_of(5)
    |> String.trim()
    |> String.split(" ")
    |> Enum.map(&(String.trim(&1, "[")))
    |> Enum.map(&(String.trim(&1, "]")))
    |> Enum.map(&parse_op/1)
    |> explore([0], MapSet.new([0]))
    |> Enum.reduce(&Kernel.+/2)
  end

  def parse_op("oct"), do: octal()
  def parse_op("bksp"), do: backspace()
  def parse_op("*"<>val), do: val |> String.to_integer() |> mult()
  def parse_op("/"<>val), do: val |> String.to_integer() |> divide()
  def parse_op(op) do
    case String.split(op, "->") do
      [val] -> val |> String.to_integer() |> append()
      [a, b] -> replace(String.to_integer(a), String.to_integer(b))
    end
  end

  def append(val), do: fn state -> state * 10 + val |> limit(state) end

  def mult(val), do: fn state -> state * val |> limit(state) end

  def divide(val), do: fn state -> div(state, val) end

  def replace(from, to) do
    from = Integer.to_string(from)
    to = Integer.to_string(to)

    fn state ->
    state
    |> Integer.to_string()
    |> String.split("", trim: true)
    |> Enum.map(fn
      ^from -> to
      val -> val
    end)
    |> Enum.join()
    |> String.to_integer()
    end
  end

  def octal() do
    fn state ->
    state
    |> Integer.to_string(8)
    |> String.to_integer()
      |> limit(state)
      end
  end

  def backspace, do: fn state -> div(state, 10) end

  def limit(n, old) when n > 9999, do: old
  def limit(n, _old), do: n

  def permute(l) do
    for x <- l, y <- l, z <-l, do: x.(y.(z.(0)))
  end

  def explore(_ops, [], seen), do: MapSet.to_list(seen)
  def explore(ops, states, seen) do
    states = states
    |> Enum.flat_map(fn s -> Enum.map(ops, fn op -> op.(s) end) end)
    |> Enum.reject(&(MapSet.member?(seen, &1)))

    explore(ops, states, MapSet.union(seen, MapSet.new(states)))
  end
end

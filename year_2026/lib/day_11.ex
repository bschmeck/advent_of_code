defmodule Day11 do
  def part_one(input \\ InputFile) do
    input.contents_of(11, :stream)
    |> Enum.map(&parse/1)
    |> Enum.reduce(2026, fn f, acc -> f.(acc) end)
  end

  def part_two(input \\ InputFile) do
    input.contents_of(11, :stream)
    |> Enum.map(&parse_rev/1)
    |> Enum.reverse()
    |> Enum.reduce([2026], fn f, acc -> step_back(f, acc) end)
    |> Enum.count()
  end

  def parse(str) do
    String.split(str, " ", trim: true)
    |> Enum.map(fn chunk ->
      case Integer.parse(chunk) do
        {i, ""} -> i
        {_i, _} -> chunk
        :error -> chunk
      end
    end)
    |> build()
  end

  def parse_rev(str) do
    String.split(str, " ", trim: true)
    |> Enum.map(fn chunk ->
      case Integer.parse(chunk) do
        {i, ""} -> i
        {_i, _} -> chunk
        :error -> chunk
      end
    end)
    |> build_rev()
  end

  def build(["acc", "=", "acc", "+", val]), do: fn acc -> acc + val end
  def build(["acc", "=", "acc", "+", val, "if", "acc", ">", criteria]) do
    fn
      acc when acc > criteria -> acc + val
      acc -> acc
    end
  end
  def build(["acc", "=", "acc", "+", val, "if", "acc", "<", criteria]) do
    fn
      acc when acc < criteria -> acc + val
      acc -> acc
    end
  end
  def build(["acc", "=", val, "-", "acc"]), do: fn acc -> val - acc end
  def build(["acc", "=", val, "-", "acc", "if", "acc", ">", criteria]) do
    fn
      acc when acc > criteria -> val - acc
      acc -> acc
    end
  end
  def build(["acc", "=", val, "-", "acc", "if", "acc", "<", criteria]) do
    fn
      acc when acc < criteria -> val - acc
      acc -> acc
    end
  end

  def step_back(f, accs) do
    accs
    |> Enum.flat_map(fn acc -> f.(acc) end)
    |> Enum.into(%MapSet{})
    |> MapSet.to_list()
  end

  def build_rev(["acc", "=", "acc", "+", val]), do: fn goal -> [goal - val] end
  def build_rev(["acc", "=", "acc", "+", val, "if", "acc", ">", criteria]) do
    fn
      goal when goal <= criteria and goal - val > criteria -> [goal, goal - val]
      goal when goal <= criteria -> [goal]
      goal -> [goal - val]
    end
  end
  def build_rev(["acc", "=", "acc", "+", val, "if", "acc", "<", criteria]) do
    fn
      goal when goal >= criteria and goal - val < criteria -> [goal, goal - val]
      goal when goal >= criteria -> [goal]
      goal -> [goal - val]
    end
  end
  def build_rev(["acc", "=", val, "-", "acc"]), do: fn goal -> [val - goal] end
  def build_rev(["acc", "=", val, "-", "acc", "if", "acc", ">", criteria]) do
    fn
      goal when goal <= criteria and val - goal > criteria -> [goal, val - goal]
      goal when goal <= criteria -> [goal]
      goal -> [val - goal]
    end
  end
  def build_rev(["acc", "=", val, "-", "acc", "if", "acc", "<", criteria]) do
    fn
      goal when goal >= criteria and val - goal < criteria -> [goal, val - goal]
      goal when goal >= criteria -> [goal]
      goal -> [val - goal]
    end
  end
end

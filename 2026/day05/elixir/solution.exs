defmodule Mic do
  def parse(t) do
    cond do
      t == "oct" -> :oct
      t == "bksp" -> :bksp
      String.starts_with?(t, "*") -> {:mul, String.to_integer(String.slice(t, 1..-1//1))}
      String.starts_with?(t, "/") -> {:div, String.to_integer(String.slice(t, 1..-1//1))}
      String.contains?(t, "->") ->
        [a, b] = String.split(t, "->")
        {:rep, a, b}
      true -> {:app, t}
    end
  end

  def ap({:app, a}, 0), do: String.to_integer(a)
  def ap({:app, a}, n), do: String.to_integer(Integer.to_string(n) <> a)
  def ap({:mul, a}, n), do: n * a
  def ap({:div, a}, n), do: div(n, a)

  def ap({:rep, a, b}, n),
    do: String.to_integer(String.replace(Integer.to_string(n), a, b))

  def ap(:oct, n), do: String.to_integer(Integer.to_string(n, 8))

  def ap(:bksp, n) do
    s = Integer.to_string(n)
    if byte_size(s) <= 1, do: 0, else: String.to_integer(binary_part(s, 0, byte_size(s) - 1))
  end

  def part1(ops) do
    {all, _} =
      Enum.reduce(1..3, {MapSet.new([0]), MapSet.new([0])}, fn _, {all, fr} ->
        nf = for n <- fr, o <- ops, into: MapSet.new(), do: ap(o, n)
        {MapSet.union(all, nf), nf}
      end)

    Enum.sum(all)
  end

  def part2(ops) do
    loop(ops, [0], MapSet.new([0]))
  end

  defp loop(_ops, [], seen), do: Enum.sum(seen)

  defp loop(ops, [n | rest], seen) do
    {st, seen} =
      Enum.reduce(ops, {rest, seen}, fn o, {st, seen} ->
        v = ap(o, n)

        if v <= 9999 and not MapSet.member?(seen, v),
          do: {[v | st], MapSet.put(seen, v)},
          else: {st, seen}
      end)

    loop(ops, st, seen)
  end
end

input = IO.read(:stdio, :eof)

ops =
  Regex.scan(~r/\[([^\]]*)\]/, input)
  |> Enum.map(fn [_, t] -> Mic.parse(String.trim(t)) end)

IO.puts(Mic.part1(ops))
IO.puts(Mic.part2(ops))

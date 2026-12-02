input = IO.read(:stdio, :eof) |> String.trim()

idx = fn
  ?r -> 0
  ?o -> 1
  ?y -> 2
  ?g -> 3
  ?b -> 4
  ?v -> 5
end

cols = input |> String.to_charlist() |> Enum.filter(&(&1 in ~c"roygbv")) |> Enum.map(idx)

dist = fn p, c ->
  d = Integer.mod(c - p, 6)
  if d == 0, do: 6, else: d
end

{_, p1} =
  Enum.reduce(cols, {0, 0}, fn c, {p, acc} -> {c, acc + dist.(p, c)} end)

counts =
  Enum.reduce(cols, {0, 0, 0, 0, 0, 0}, fn c, t -> put_elem(t, c, elem(t, c) + 1) end)

defmodule Greedy do
  def pick(p, counts) do
    Enum.find_value(6..1//-1, fn d ->
      c = rem(p + d, 6)
      if elem(counts, c) > 0, do: {c, d}
    end)
  end

  def run(_p, _counts, 0, acc), do: acc

  def run(p, counts, n, acc) do
    {c, d} = pick(p, counts)
    run(c, put_elem(counts, c, elem(counts, c) - 1), n - 1, acc + d)
  end
end

p2 = Greedy.run(0, counts, length(cols), 0)

IO.puts(p1)
IO.puts(p2)

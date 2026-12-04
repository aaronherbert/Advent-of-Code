defmodule S do
  def cls(_s, n, i, _p, _cur) when i >= n, do: true

  def cls(s, n, i, p, cur) do
    c = :binary.at(s, i)

    cond do
      c == ?? -> cls(s, n, i + p, p, cur)
      cur == nil -> cls(s, n, i + p, p, c)
      cur == c -> cls(s, n, i + p, p, cur)
      true -> false
    end
  end

  def ok?(s, n, p) do
    Enum.all?(0..(p - 1), fn r -> cls(s, n, r, p, nil) end)
  end

  def solve(s) do
    n = byte_size(s)
    if n == 0, do: 0, else: Enum.find(1..n, fn p -> ok?(s, n, p) end)
  end
end

lines = IO.read(:stdio, :eof) |> String.split(~r/\s+/, trim: true)
p1 = lines |> Enum.map(&S.solve/1) |> Enum.sum()
p2 = S.solve(Enum.join(lines))
IO.puts(p1)
IO.puts(p2)

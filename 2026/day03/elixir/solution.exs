defmodule S do
  def tree?(bin, w, h, x, y) do
    x >= 0 and y >= 0 and x < w and y < h and :binary.at(bin, y * w + x) == 1
  end
end

lines =
  IO.read(:stdio, :eof)
  |> String.split("\n", trim: true)
  |> Enum.map(&String.trim/1)
  |> Enum.reject(&(&1 == ""))

h = length(lines)
w = lines |> Enum.map(&String.length/1) |> Enum.max()

bin =
  lines
  |> Enum.map(fn l -> l |> String.pad_trailing(w, ".") |> String.to_charlist() |> Enum.map(&if(&1 == ?#, do: 1, else: 0)) end)
  |> List.flatten()
  |> :erlang.list_to_binary()

trees =
  for {l, y} <- Enum.with_index(lines),
      {c, x} <- Enum.with_index(String.to_charlist(l)),
      c == ?#,
      do: {x, y}

{c1, c2} =
  Enum.reduce(trees, {0, 0}, fn {px, py}, acc ->
    Enum.reduce(trees, acc, fn {qx, qy}, {a1, a2} = acc2 ->
      a = qx - px
      b = qy - py

      if a > 0 and b >= 0 and
           S.tree?(bin, w, h, px + a - b, py + b + a) and
           S.tree?(bin, w, h, px - b, py + a) do
        {if(b == 0, do: a1 + 1, else: a1), a2 + 1}
      else
        acc2
      end
    end)
  end)

IO.puts(c1)
IO.puts(c2)

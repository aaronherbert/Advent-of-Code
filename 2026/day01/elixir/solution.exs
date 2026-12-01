input = IO.read(:stdio, :eof)

freq =
  input
  |> String.split(~r/\s+/, trim: true)
  |> Enum.map(&String.to_integer/1)
  |> Enum.frequencies()

sorted = Enum.sort_by(freq, fn {id, c} -> {c, id} end)

prod = fn l -> l |> Enum.map(&elem(&1, 0)) |> Enum.reduce(1, &*/2) end

IO.puts(prod.(Enum.take(Enum.reverse(sorted), 3)))
IO.puts(prod.(Enum.take(sorted, 3)))

counts =
  "./input.txt"
  |> File.stream!()
  |> Stream.map(&String.trim/1)
  |> Stream.map(&String.to_integer/1)
  |> Enum.frequencies()

counts
|> Enum.sort_by(fn {_key, value} -> value end, :desc)
|> Enum.take(3)
|> Enum.map(fn {id, _} -> id end)
|> Enum.product()
|> IO.inspect()

counts
|> Enum.sort_by(fn {_key, value} -> value end)
|> Enum.take(3)
|> Enum.map(fn {id, _} -> id end)
|> Enum.product()
|> IO.inspect()

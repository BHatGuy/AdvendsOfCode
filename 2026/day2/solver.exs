mapping = %{"r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5}

defmodule Dist do
  def distance([a, b]) when a < b, do: b - a
  def distance([a, b]) when a > b, do: 6 - a + b
  def distance([a, b]) when a == b, do: 6
end

instructions =
  "./input.txt"
  |> File.stream!()
  |> Stream.map(&String.trim/1)
  |> Stream.flat_map(&String.graphemes/1)
  |> Enum.to_list()

(["r"] ++ instructions)
|> Enum.map(&Map.fetch!(mapping, &1))
|> Enum.chunk_every(2, 1, :discard)
|> Enum.map(&Dist.distance/1)
|> Enum.sum()
|> IO.inspect()

(["r"] ++ instructions)
|> Enum.map(&Map.fetch!(mapping, &1))
|> Enum.sort_by(
  fn x ->
    case x do
      0 -> 99
      _ -> x
    end
  end,
  :desc
)
|> IO.inspect()
|> Enum.chunk_every(2, 1, :discard)
|> Enum.map(&Dist.distance/1)
|> IO.inspect()
|> Enum.sum()
|> IO.inspect()

[input | _] = System.argv()

lines =
  input
  |> File.stream!()
  |> Stream.map(&String.trim/1)
  |> Enum.to_list()

trees =
  for {line, line_idx} <- Enum.with_index(lines),
      {"#", char_idx} <- Enum.with_index(String.graphemes(line)) do
    {line_idx, char_idx}
  end

tree_map = MapSet.new(trees)
by_row = Enum.group_by(trees, &elem(&1, 0), &elem(&1, 1))

for {row, col} <- trees,
    other <- by_row[row] -- [col],
    col < other,
    l = abs(other - col),
    MapSet.member?(tree_map, {row + l, col}) && MapSet.member?(tree_map, {row + l, other}) do
  [{row, col}, {row, other}, {row + l, col}, {row + l, other}]
end
|> Enum.count()
|> IO.inspect()

for a <- trees,
    b <- trees,
    a < b,
    {a1, a2} = a,
    {b1, b2} = b,
    {x1, x2} = {a1 - b1, a2 - b2},
    c = {a1 - x2, a2 + x1},
    d = {b1 - x2, b2 + x1},
    MapSet.member?(tree_map, c) && MapSet.member?(tree_map, d) do
  {a, b, c, d}
end
|> Enum.count()
|> div(2)
|> IO.inspect()

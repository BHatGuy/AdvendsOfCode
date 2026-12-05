[input | _] = System.argv()

defmodule Perms do
  # All permutations of exactly `k` elements from the list
  def permutations(_list, 0), do: [[]]

  def permutations(list, k) do
    for x <- list, rest <- permutations(list, k - 1), do: [x | rest]
  end

  # All permutations of length 1..max
  def up_to(list, max) do
    for k <- 1..max//1, perm <- permutations(list, k), do: perm
  end
end

defmodule Button do
  def parse("[" <> rest) do
    case String.split_at(rest, -1) do
      {inner, "]"} -> parse_inner(inner)
      _ -> {:error, :unclosed}
    end
  end

  defp parse_inner("bksp"), do: {:bksp}
  defp parse_inner("oct"), do: {:okt}
  defp parse_inner("*" <> n), do: {:mul, String.to_integer(n)}
  defp parse_inner("/" <> n), do: {:div, String.to_integer(n)}

  defp parse_inner(s) do
    case String.split(s, "->") do
      [x, y] -> {:map, String.to_integer(x), String.to_integer(y)}
      [x] -> {:num, String.to_integer(x)}
    end
  end

  defp evalb({:bksp}, acc), do: div(acc, 10)
  defp evalb({:num, n}, acc), do: acc * 10 + n
  defp evalb({:mul, n}, acc), do: acc * n
  defp evalb({:div, n}, acc), do: div(acc, n)

  defp evalb({:map, a, b}, acc) do
    Integer.to_string(acc)
    |> String.replace(Integer.to_string(a), Integer.to_string(b))
    |> String.to_integer()
  end

  defp evalb({:okt}, acc) do
    Integer.to_string(acc, 8) |> String.to_integer()
  end

  def eval(buttons) do
    Enum.reduce(buttons, 0, &evalb/2)
  end

  def random_shit_go(acc, visited, buttons) do
    visited = MapSet.put(visited, acc)

    new_accs =
      buttons
      |> Enum.map(&evalb(&1, acc))
      |> Enum.uniq()
      |> Enum.filter(fn x -> x < 10000 end)
      |> Enum.reject(&MapSet.member?(visited, &1))

    Enum.reduce(new_accs, visited, fn new_acc, visited ->
      random_shit_go(new_acc, visited, buttons)
    end)
  end
end

buttons =
  File.read!(input)
  |> String.split()
  |> Enum.to_list()
  |> Enum.map(&Button.parse/1)

permutations =
  buttons |> Perms.up_to(3)

for presses <- permutations do
  Button.eval(presses)
end
|> Enum.uniq()
|> Enum.sum()
|> IO.inspect()

Button.random_shit_go(0, MapSet.new(), buttons)
|> Enum.sum()
|> IO.inspect()

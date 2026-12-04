defmodule Barcode do
  def check?(pat, code) do
    l = code |> String.length()
    print = pat |> String.graphemes() |> Stream.cycle() |> Enum.take(l)

    Enum.zip(print, String.graphemes(code))
    |> Enum.map(fn {p, c} -> p == c || c == "?" end)
    |> Enum.all?()
  end

  def checkLen?(code, l) do
    chrs = String.graphemes(code)

    chrs
    |> Enum.with_index()
    |> Enum.all?(fn {chr, i} ->
      chr == "?" or
        chrs
        |> Enum.drop(i)
        |> Stream.take_every(l)
        |> Enum.all?(&(&1 == "?" or &1 == chr))
    end)
  end
end

[input | _] = System.argv()

codes =
  File.stream!(input)
  |> Stream.map(&String.trim/1)
  |> Enum.to_list()

for code <- codes do
  Enum.find(1..String.length(code), fn l -> Barcode.checkLen?(code, l) end)
end
|> Enum.sum()
|> IO.inspect()

long_code = Enum.join(codes)

Enum.find(1..String.length(long_code), fn l -> Barcode.checkLen?(long_code, l) end)
|> IO.inspect()

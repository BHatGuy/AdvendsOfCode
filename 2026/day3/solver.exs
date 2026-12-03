[input | _] = System.argv()

forest =
  input
  |> File.stream!()
  |> Stream.map(&String.trim/1)
  |> Enum.to_list()

forest |> IO.inspect()

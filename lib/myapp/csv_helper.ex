defmodule Myapp.CSVHelper do
  # Merges dataset1.csv and dataset2.csv line by line into merged.csv
  def merge_csv do
    user_file = "priv/repo/dataset1.csv"
    location_file = "priv/repo/dataset2.csv"
    output_file = "priv/repo/merged.csv"

    # Open output file in write mode
    {:ok, file} = File.open(output_file, [:write])

    # Write headers once
    IO.write(file, "name,dob,gender,country,city\n")

    users = File.stream!(user_file) |> Stream.drop(1)
    locations = File.stream!(location_file) |> Stream.drop(1)

    Stream.zip(users, locations)
    |> Stream.each(fn {user_line, location_line} ->
      user = String.trim(user_line)
      location = String.trim(location_line)
      IO.write(file, user <> "," <> location <> "\n")
    end)
    |> Stream.run()

    File.close(file)
  end
end

defmodule MyApp.Importer do
  alias Myapp.Repo
  alias Myapp.MultiUser

  # Import merged.csv into Postgres in batches
  def import_csv(file_path) do
    file_path
    |> File.stream!()
    |> Stream.drop(1) # skip header
    |> Stream.map(&String.trim/1)
    |> Stream.map(fn line ->
      [name, gender ,dob, country, city] = String.split(line, ",")
      now = DateTime.utc_now() |> DateTime.truncate(:second)


      %{
        name: name,
        gender: gender,
        dob: Date.from_iso8601!(dob),
        country: country,
        city: city,
        inserted_at: now,
        updated_at: now
        }

    end)
    |> Enum.chunk_every(1000) # batch insert in 1000 rows
    |> Enum.each(fn chunk ->
      Repo.insert_all(MultiUser, chunk)
    end)
  end
end

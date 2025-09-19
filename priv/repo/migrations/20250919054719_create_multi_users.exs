defmodule Myapp.Repo.Migrations.CreateMultiUsers do
  use Ecto.Migration

  def change do
    create table(:multi_users) do
      add :name, :string
      add :dob, :date
      add :gender, :string
      add :country, :string
      add :city, :string

      timestamps(type: :utc_datetime)
    end
  end
end

defmodule Myapp.MultiUser do
  use Ecto.Schema
  import Ecto.Changeset

  schema "multi_users" do
    field :name, :string
    field :dob, :date
    field :gender, :string
    field :country, :string
    field :city, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(multi_user, attrs) do
    multi_user
    |> cast(attrs, [:name, :dob, :gender, :country, :city])
    |> validate_required([:name, :dob, :gender, :country, :city])
  end
end

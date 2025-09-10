defmodule JumpApp.Repo.Migrations.CreateConversions do
  use Ecto.Migration

  def change do
    create table(:conversions) do
      add :history, :map
      add :target_currency, :string

      timestamps(type: :utc_datetime)
    end
  end
end

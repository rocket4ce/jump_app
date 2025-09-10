defmodule JumpApp.Conversions.Conversion do
  use Ecto.Schema
  import Ecto.Changeset

  JumpApp.Services.Currency

  schema "conversions" do
    field :history, :map
    field :target_currency, :string

    timestamps(type: :utc_datetime)
  end

  @doc false
  def changeset(conversion, attrs) do
    conversion
    |> cast(attrs, [:target_currency])
    |> validate_required([:target_currency])
    |> create_history()
  end

  defp create_history(changeset) do
    target = get_field(changeset, :target_currency)

    if target do
      currencies = Currency.get_all_currency_rates_data()
      target_value = Map.get(currencies, target)

      usd = Map.get(currencies, "USD")

      old_history = get_field(changeset, :history) || %{}

      new_history = %{
        "usd_rates" => usd,
        "target_value" => target_value,
        "target_currency" => target,
        "inserted_at" => DateTime.utc_now()
      }
      put_change(changeset, :history, Map.put(old_history, new_history))
    else
      changeset
    end

  end
end

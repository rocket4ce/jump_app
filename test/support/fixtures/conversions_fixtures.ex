defmodule JumpApp.ConversionsFixtures do
  @moduledoc """
  This module defines test helpers for creating
  entities via the `JumpApp.Conversions` context.
  """

  @doc """
  Generate a conversion.
  """
  def conversion_fixture(attrs \\ %{}) do
    {:ok, conversion} =
      attrs
      |> Enum.into(%{
        history: %{},
        target_currency: "some target_currency"
      })
      |> JumpApp.Conversions.create_conversion()

    conversion
  end
end

defmodule JumpApp.Services.Currency do
  def get_all_currency_rates_data() do
    Req.get!("https://open.er-api.com/v6/latest/USD").body["rates"]
  end
end

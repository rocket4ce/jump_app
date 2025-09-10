defmodule JumpApp.Repo do
  use Ecto.Repo,
    otp_app: :jump_app,
    adapter: Ecto.Adapters.Postgres
end

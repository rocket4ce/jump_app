defmodule JumpAppWeb.PageController do
  use JumpAppWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

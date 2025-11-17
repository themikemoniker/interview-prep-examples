defmodule JwtDemoWeb.PageController do
  use JwtDemoWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

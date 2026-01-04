defmodule TartaletaWeb.PageController do
  use TartaletaWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end

defmodule Tartaleta.Repo do
  use Ecto.Repo,
    otp_app: :tartaleta,
    adapter: Ecto.Adapters.Postgres
end

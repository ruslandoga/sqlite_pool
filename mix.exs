defmodule SQLitePool.MixProject do
  use Mix.Project

  def project do
    [
      app: :sqlite_pool,
      version: "0.1.0",
      elixir: "~> 1.20",
      start_permanent: Mix.env() == :prod,
      deps: deps()
    ]
  end

  defp deps do
    [
      {:sqlite_nif, github: "ruslandoga/sqlite_nif"},
      {:nimble_pool, "~> 1.2"}
    ]
  end
end

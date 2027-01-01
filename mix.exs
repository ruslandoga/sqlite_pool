defmodule SQLitePool.MixProject do
  use Mix.Project

  def project do
    [
      app: :sqlite_pool,
      version: "0.1.0",
      elixir: "~> 1.20",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      dialyzer: [
        plt_local_path: "plts",
        plt_core_path: "plts"
      ]
    ]
  end

  defp deps do
    [
      {:sqlite_nif, github: "ruslandoga/sqlite_nif"},
      {:nimble_pool, "~> 1.2"},
      {:dialyxir, "~> 1.0", only: [:dev, :test], runtime: false}
    ]
  end
end

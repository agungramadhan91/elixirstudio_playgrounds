import Config

config :play, Play.Repo,
  database: "db_playground",
  username: "postgres",
  password: "postgres",
  hostname: "localhost"

config :play, ecto_repos: [Play.Repo]

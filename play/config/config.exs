import Config

config :play, Play.Repo,
  database: "play_repo",
  username: "postgres",
  password: "postgres",
  hostname: "localhost"

config :play, ecto_repos: [Play.Repo]

defmodule Play.Application do
  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Play.Repo
      # other children (like Phoenix.Endpoint, etc.)
    ]

    opts = [strategy: :one_for_one, name: Play.Supervisor]
    Supervisor.start_link(children, opts)
  end
end

defmodule PosSystem.Application do
  alias PosSystem.Order.Supervisor, as: OrderSupervisor
  alias PosSystem.Revenue.Server, as: RevenueServer
  use Application

  @impl true
  def start(_start_type, _start_args) do
    children = [
      {Registry, keys: :unique, name: PosSystem.OrderRegistry},
      {OrderSupervisor, []},
      {RevenueServer, []}
    ]

    opts = [strategy: :one_for_one, name: PosSystem.RootSupervisor]

    Supervisor.start_link(children, opts)
  end
end

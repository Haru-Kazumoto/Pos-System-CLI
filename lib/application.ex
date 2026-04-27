defmodule PosSystem.Application do
  alias PosSystem.Revenue.Server, as: RevenueServer
  alias PosSystem.Order.DynamicSupervisor, as: OrderDynamicSupervisor
  alias PosSystem.Inventory.Server, as: InventoryServer
  use Application

  @impl true
  def start(_start_type, _start_args) do
    children = [
      {Registry, keys: :unique, name: PosSystem.OrderRegistry},
      {OrderDynamicSupervisor, []},
      {InventoryServer, []},
      {RevenueServer, []}
    ]

    opts = [strategy: :one_for_one, name: PosSystem.RootSupervisor]

    Supervisor.start_link(children, opts)
  end
end

defmodule PosSystem.Order.Supervisor do
  alias PosSystem.Order.DynamicSupervisor, as: OrderDynamicSupervisor
  use Supervisor

  def start_link(_args) do
    Supervisor.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  @impl true
  def init(:ok) do
    children = [
      {OrderDynamicSupervisor, []}
    ]

    IO.puts("Order Supervisor started")
    Supervisor.init(children, strategy: :one_for_one)
  end
end

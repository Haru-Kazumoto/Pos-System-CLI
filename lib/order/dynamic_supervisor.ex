defmodule PosSystem.Order.DynamicSupervisor do
  use DynamicSupervisor

  def start_link(_args) do
    DynamicSupervisor.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  @impl true
  def init(:ok) do
    IO.puts("Order DynamicSupervisor started")
    DynamicSupervisor.init(strategy: :one_for_one)
  end
end

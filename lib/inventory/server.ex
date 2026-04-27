# NOTE:
# This server is not registered by independent supervisor yet.
# It is started by the application and will be used by Order Server to check inventory.
# It'll be registered by DynamicSupervisor in the future when we want to create multiple inventory processes.
# Once it is registered by DynamicSupervisor, we can remove it from the application and start it dynamically when needed.
defmodule PosSystem.Inventory.Server do
  alias PosSystem.Inventory.Service, as: Service
  use GenServer

  def start_link(_args) do
    GenServer.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  def add_item(item) do
    GenServer.cast(__MODULE__, {:add_item, item})
  end

  def get_inventories() do
    GenServer.call(__MODULE__, :get_inventories)
  end

  @impl true
  def init(:ok) do
    IO.puts("Inventory GenServer started")
    {:ok, []}
  end

  @impl true
  def handle_cast({:add_item, item}, state) do
    new_state = Service.add_item(state, item)

    {:noreply, new_state}
  end

  @impl true
  def handle_call(:get_inventories, _from, state) do
    inventories = Service.get_inventories(state)

    {:reply, inventories, state}
  end
end

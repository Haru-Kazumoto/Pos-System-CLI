defmodule PosSystem.Revenue.Server do
  alias PosSystem.Revenue.Entity, as: Revenue
  alias PosSystem.Revenue.Service, as: Service
  use GenServer

  def start_link(_args) do
    GenServer.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  # Client API
  def add_revenue(%Revenue{} = revenue) do
    GenServer.cast(__MODULE__, {:add_revenue, revenue})
  end

  def get_revenues do
    GenServer.call(__MODULE__, :get_revenues)
  end

  # Server Callbacks
  @impl true
  def init(:ok) do
    IO.puts("Revenue GenServer started")
    {:ok, []}
  end

  @impl true
  def handle_cast({:add_revenue, revenue}, state) do
    new_state = Service.add_revenue(state, revenue)
    {:noreply, new_state}
  end

  @impl true
  def handle_call(:get_revenues, _from, state) do
    {:reply, Service.get_revenues(state), state}
  end
end

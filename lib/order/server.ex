defmodule PosSystem.Order.Server do
  alias PosSystem.Order.Service, as: Service
  use GenServer

  def start_link(_args) do
    GenServer.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  def add_order(items, cashier_name),
    do: GenServer.cast(__MODULE__, {:add_order, %{items: items, cashier_name: cashier_name}})

  def get_orders(),
    do: GenServer.call(__MODULE__, :get_orders)

  def get_orders_by_order_id(order_id),
    do: GenServer.call(__MODULE__, {:get_orders_by_order_id, order_id})

  def get_orders_by_cashier_name(cashier_name),
    do: GenServer.call(__MODULE__, {:get_orders_by_cashier_name, cashier_name})

  def mark_done_order(order_id),
    do: GenServer.cast(__MODULE__, {:mark_done, order_id})

  # Server Callbacks
  @impl true
  def init(:ok), do: {:ok, []}

  @impl true
  def handle_cast({:add_order, order}, state) do
    new_state = Service.add_order(state, order.items, order.cashier_name)
    {:noreply, new_state}
  end

  @impl true
  def handle_cast({:mark_done, order_id}, state) do
    new_state = Service.mark_done_order(state, order_id)

    case new_state do
      {:error, _} -> {:noreply, state}
      {:ok, updated_state} -> {:noreply, updated_state}
    end
  end

  @impl true
  def handle_call(:get_orders, _from, state) do
    {:reply, state, state}
  end

  @impl true
  def handle_call({:get_orders_by_cashier_name, cashier_name}, _from, state) do
    result = Service.get_order_by_cashier_name(state, cashier_name)
    {:reply, result, state}
  end

  @impl true
  def handle_call({:get_orders_by_order_id, order_id}, _from, state) do
    result = Service.get_order_items_by_order_id(state, order_id)
    {:reply, result, state}
  end
end

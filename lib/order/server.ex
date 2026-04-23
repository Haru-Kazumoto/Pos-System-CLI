defmodule PosSystem.Order.Server do
  alias PosSystem.Order.Service, as: Service
  alias PosSystem.Revenue.Server, as: RevenueServer
  alias PosSystem.Revenue.Entity, as: Revenue
  use GenServer

  defp via(order_uid) do
    {:via, Registry, {PosSystem.OrderRegistry, order_uid}}
  end

  def start_link(order_uid) do
    GenServer.start_link(__MODULE__, order_uid, name: via(order_uid))
  end

  def add_order(order_uid, items, cashier_name),
    do: GenServer.cast(via(order_uid), {:add_order, %{items: items, cashier_name: cashier_name}})

  def get_orders(order_uid),
    do: GenServer.call(via(order_uid), :get_orders)

  def get_orders_by_order_id(order_uid, order_id),
    do: GenServer.call(via(order_uid), {:get_orders_by_order_id, order_id})

  def get_orders_by_cashier_name(order_uid, cashier_name),
    do: GenServer.call(via(order_uid), {:get_orders_by_cashier_name, cashier_name})

  def mark_done_order(order_uid, order_id),
    do: GenServer.cast(via(order_uid), {:mark_done, order_id})

  # TESTING OF OTP LIFECYCLE PURPOSE
  def crash_it(order_uid) do
    GenServer.cast(via(order_uid), :crash)
  end

  # Server Callbacks
  @impl true
  def init(order_uid) do
    IO.puts("Order GenServer started")
    {:ok, %{id: order_uid, data: []}}
  end

  @impl true
  def handle_cast(:crash, _state) do
    IO.puts("Crashing the Order GenServer")
    raise "Server order is crashing!"
  end

  @impl true
  def handle_cast({:add_order, order}, state) do
    new_state = Service.add_order(state, order.items, order.cashier_name)

    new_state.data
    |> List.first()
    |> case do
      nil -> nil
      order ->
        RevenueServer.add_revenue(%Revenue{
          amount: order.total_price,
          order_number: order.order_number,
          operator_name: order.cashier_name,
          date: order.date
        })
    end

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

defmodule PosSystem.Order.Service do
  alias PosSystem.Order.Entity, as: Order
  alias PosSystem.OrderItems.Entity, as: OrderItems

  defp create_order_number() do
    # Generate a random order number
    "ORDER-" <> Enum.join(Enum.take_random(0..9, 8))
  end

  defp create_order_data(items, cashier_name) when is_list(items) do
    %Order{
      id: :erlang.unique_integer([:positive]),
      order_number: create_order_number(),
      items: Enum.map(items, fn %OrderItems{} = item ->
        %OrderItems{
          id: :erlang.unique_integer([:positive]),
          item_name: item.item_name,
          quantity: item.quantity,
          price: item.price,
          description: item.description
        }
      end),
      cashier_name: cashier_name,
      date: Date.utc_today(),
      total_price: Enum.reduce(items, 0, fn %OrderItems{} = item, acc ->
        acc + item.quantity * item.price
      end),
      status: "PENDING"
    }
  end

  def create_instance_order(order_uid) do
    DynamicSupervisor.start_child(
      PosSystem.Order.DynamicSupervisor,
      {PosSystem.Order.Server, order_uid}
    )
  end

  def add_order(order, items, cashier_name) when is_list(items) and items != [] do
    new_data = create_order_data(items, cashier_name)

    # Add the new order to the existing list of orders
    %{order | data: [new_data | order.data]}
  end

  def get_order_by_cashier_name(order, cashier_name) do
    keyword = String.downcase(cashier_name)

    Enum.filter(order, fn order ->
      order.cashier_name
      |> String.downcase()
      |> String.contains?(keyword)
    end)
  end

  def get_order_items_by_order_id(order, order_id) do
    order
    |> Enum.find(fn order -> order.id == order_id end)
    |> case do
      nil -> {:error, "Order not found"}
      order -> {:ok, order}
    end
  end

  def get_order_by_date(order, date) do
    Enum.filter(order, fn order ->
      order.date == date
    end)
  end

  def mark_done_order(orders, order_id) when Kernel.is_integer(order_id) do
    find_order = Enum.find(orders, fn %Order{} = data -> data.id == order_id end)

    case find_order do
      nil ->
        {:error, "Order not found"}

      %Order{} = found ->
        updated_order = %Order{found | status: "DONE"}
        rest_state = Enum.filter(orders, fn %Order{} = data -> data.id != order_id end)

        {:ok, [updated_order | rest_state]}
    end
  end

  def mapping_order_data(%Order{} = order) do
    Enum.map(order, fn %Order{} = data ->
      %{
        id: data.id,
        order_number: data.order_number,
        items: data.items,
        cashier_name: data.cashier_name,
        date: data.date,
        status: data.status
      }
    end)
  end
end

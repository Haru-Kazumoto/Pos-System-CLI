defmodule PosSystem.Order do
  alias PosSystem.Order.Server, as: Server
  alias PosSystem.Order.Service, as: Service

  def create_instance(server_uid) do
    Service.create_instance_order(server_uid)

    "Instance of Order GenServer created with UID: #{server_uid}"
  end

  def add_order(order_uid, items, cashier_name) do
    Server.add_order(order_uid, items, cashier_name)

    "Order added to Order GenServer with UID: #{order_uid}"
  end

  def get_orders(order_uid) do
    Server.get_orders(order_uid)
  end

  @spec get_orders_by_order_id(any(), any()) :: any()
  def get_orders_by_order_id(order_uid, order_id) do
    Server.get_orders_by_order_id(order_uid, order_id)
  end

  def get_orders_by_cashier_name(order_uid, cashier_name) do
    Server.get_orders_by_cashier_name(order_uid, cashier_name)
  end

  def mark_done_order(order_uid, order_id) do
    Server.mark_done_order(order_uid, order_id)

    "Order with ID: #{order_id} marked as DONE in Order GenServer with UID: #{order_uid}"
  end

  # TESTING OF OTP LIFECYCLE PURPOSE
  def crash_it(order_uid) do
    Server.crash_it(order_uid)
  end
end

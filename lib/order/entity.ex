defmodule PosSystem.Order.Entity do
  @enforce_keys [:id, :order_number, :items, :cashier_name, :date, :status]
  defstruct [:id, :order_number, :items, :cashier_name, :date, :status]
end

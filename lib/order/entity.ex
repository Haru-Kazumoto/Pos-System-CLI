defmodule PosSystem.Order.Entity do
  @enforce_keys [:order_number, :items, :cashier_name, :date, :status]
  defstruct [:id, :order_number, :items, :cashier_name, :date, :total_price, :status]
end

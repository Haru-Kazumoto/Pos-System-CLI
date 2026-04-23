defmodule PosSystem.Revenue.Entity do
  @enforce_keys [:amount, :order_number, :operator_name, :date]
  defstruct [:id, :amount, :order_number, :operator_name, :date]
end

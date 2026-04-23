defmodule PosSystem.OrderItems.Entity do
  @enforce_keys [:item_name, :quantity, :description]
  defstruct [:id, :item_name, :quantity, :description]
end

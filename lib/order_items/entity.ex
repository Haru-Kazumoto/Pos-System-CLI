defmodule PosSystem.OrderItems.Entity do
  @enforce_keys [:item_name, :quantity, :price, :description]
  defstruct [:id, :item_name, :quantity, :price, :description]
end

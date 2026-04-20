defmodule PosSystem.OrderItems.OrderItems do
  @enforce_keys [:id, :item_name, :quantity, :description]
  defstruct [:id, :item_name, :quantity, :description]
end

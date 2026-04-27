defmodule PosSystem.Inventory.Entity do
  @enforce_keys [:name, :quantity, :price]
  defstruct [:id, :name, :quantity, :price]
end

defmodule PosSystem.Inventory.Service do
  alias PosSystem.Inventory.Entity, as: Inventory

  # Creating a new inventory instance using DynamicSupervisor to manage inventory processes dynamically.
  # def create_instance_inventory(inventory_uid) do
  #   DynamicSupervisor.start_child(
  #     PosSystem.Inventory.DynamicSupervisor,
  #     {PosSystem.Inventory.Server, inventory_uid}
  #   )
  # end

  def create_inventory_data(item) when is_map(item) do
    %Inventory{
      id: :erlang.unique_integer([:positive]),
      name: item.name,
      quantity: item.quantity,
      price: item.price
    }
  end

  def add_item(inventories, item) do
    new_items = Enum.map(item, &create_inventory_data/1)

    new_items ++ inventories
  end

  def get_inventories(inventories) do
    inventories
  end
end

defmodule PosSystem.Inventory do
  # alias PosSystem.Inventory.Service, as: InventoryService
  alias PosSystem.Inventory.Server, as: InventoryServer

  # def create_instance_inventory(inventory_uid) do
  #   InventoryService.create_instance_inventory(inventory_uid)
  # end

  def add_item(items) when is_list(items) do
    InventoryServer.add_item(items)
  end

  def get_inventories() do
    InventoryServer.get_inventories()
  end
end

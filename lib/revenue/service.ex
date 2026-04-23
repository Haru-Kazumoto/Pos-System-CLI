defmodule PosSystem.Revenue.Service do
  alias PosSystem.Revenue.Entity, as: Revenue

  # creating object
  defp create_revenue(revenue) do
    %Revenue{
      id: :erlang.unique_integer([:positive]),
      amount: revenue.amount,
      order_number: revenue.order_number,
      operator_name: revenue.operator_name,
      date: revenue.date
     }
  end

  def add_revenue(lists, revenue) when is_list(lists) do
    new_revenue = create_revenue(revenue)

    # Add the new revenue to the existing list of revenues
    [new_revenue | lists]
  end

  def get_revenues(revenues) do
    revenues
  end

  def get_revenue_by_operator_name(revenues, operator_name) do
    keyword = String.downcase(operator_name)

    Enum.filter(revenues, fn revenue ->
      revenue.operator_name
      |> String.downcase()
      |> String.contains?(keyword)
    end)
  end

  def get_revenue_by_id(revenues, id) do
    revenues
    |> Enum.find(fn revenue -> revenue.id == id end)
    |> case do
      nil -> {:error, "Revenue not found"}
      revenue -> {:ok, revenue}
    end
  end

  def count_today_revenue() do
    # This is a placeholder implementation. In a real application, you would query your data store to calculate today's revenue.
    1000
  end
end

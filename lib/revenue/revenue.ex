defmodule PosSystem.Revenue do
  alias PosSystem.Revenue.Entity, as: RevenueEntity
  alias PosSystem.Revenue.Server, as: RevenueServer

  def add_revenue(revenue_data) do
    RevenueServer.add_revenue(%RevenueEntity{
      amount: revenue_data.amount,
      order_number: revenue_data.order_number,
      operator_name: revenue_data.operator_name,
      date: revenue_data.date
    })
  end

  def get_revenues() do
    RevenueServer.get_revenues()
  end

  def get_revenue_by_operator_name(operator_name) do
    RevenueServer.get_revenues()
    |> Enum.filter(fn revenue ->
      revenue.operator_name
      |> String.downcase()
      |> String.contains?(String.downcase(operator_name))
    end)
  end

  def get_revenue_by_id(id) do
    RevenueServer.get_revenues()
    |> Enum.find(fn revenue -> revenue.id == id end)
    |> case do
      nil -> {:error, "Revenue not found"}
      revenue -> {:ok, revenue}
    end
  end

  def count_today_revenue() do
    RevenueServer.get_revenues()
    |> Enum.filter(fn revenue ->
      revenue.date == Date.utc_today()
    end)
    |> Enum.reduce(0, fn revenue, acc -> acc + revenue.amount end)
  end
end

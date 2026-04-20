defmodule PosSystemTest do
  use ExUnit.Case
  doctest PosSystem

  test "greets the world" do
    assert PosSystem.hello() == :world
  end
end

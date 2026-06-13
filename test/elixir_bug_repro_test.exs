defmodule ElixirBugReproTest do
  use ExUnit.Case
  doctest ElixirBugRepro

  test "greets the world" do
    assert ElixirBugRepro.hello() == :world
  end
end

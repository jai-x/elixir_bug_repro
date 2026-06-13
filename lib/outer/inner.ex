defmodule Outer.Inner do
  # If the `defstruct` is not in both places, you get a compile error with no crash
  defstruct [:value]

  def foo(), do: %__MODULE__{value: 1}
end

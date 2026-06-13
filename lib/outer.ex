defmodule Outer do
  # Stub
  defmodule Inner do
    # If the `defstruct` is in both places, you just get a normal warning with no crash
    # defstruct [:value]

    def foo(), do: :nothing
  end
end

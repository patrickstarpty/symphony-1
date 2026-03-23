defmodule Mix.Tasks.Hello do
  @moduledoc "Prints Hello world to stdout."
  @shortdoc "Prints Hello world"

  use Mix.Task

  @impl Mix.Task
  @spec run([String.t()]) :: :ok
  def run(_args) do
    IO.puts("Hello world")
  end
end

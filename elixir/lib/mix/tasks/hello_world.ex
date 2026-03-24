defmodule Mix.Tasks.HelloWorld do
  @moduledoc "A CLI tool that prints Hello world."
  @shortdoc "Prints Hello world"

  use Mix.Task

  @impl Mix.Task
  @spec run([String.t()]) :: :ok
  def run(_args) do
    IO.puts("Hello world")
  end
end

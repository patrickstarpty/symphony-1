defmodule Mix.Tasks.HelloWorldTest do
  use ExUnit.Case, async: true

  import ExUnit.CaptureIO

  alias Mix.Tasks.HelloWorld

  setup do
    Mix.Task.reenable("hello_world")
    :ok
  end

  test "prints Hello world" do
    output = capture_io(fn -> HelloWorld.run([]) end)
    assert output == "Hello world\n"
  end

  test "ignores arguments" do
    output = capture_io(fn -> HelloWorld.run(["--verbose", "extra"]) end)
    assert output == "Hello world\n"
  end
end

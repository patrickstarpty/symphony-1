defmodule Mix.Tasks.HelloTest do
  use ExUnit.Case, async: true

  alias Mix.Tasks.Hello

  import ExUnit.CaptureIO

  describe "run/1" do
    test "prints Hello world" do
      output = capture_io(fn -> Hello.run([]) end)
      assert output == "Hello world\n"
    end
  end
end

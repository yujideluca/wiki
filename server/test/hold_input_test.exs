defmodule Wiki.HoldInputTest do
  @moduledoc "Bug-finding tests for the odd inputs of `wiki hold` (UP-10, UP-11): found in the review of 2026-12-14."
  use Wiki.ContentCase, async: false
  import ExUnit.CaptureIO
  alias Wiki.Content.Hold

  setup %{dir: dir} do
    System.put_env("WIKI_STATE_DIR", Path.join(dir, "state"))
    on_exit(fn -> System.delete_env("WIKI_STATE_DIR") end)
    :ok
  end

  # REQ UP-11
  test "a project name with a trailing newline is not a project name" do
    refute Hold.valid_project?("r1\n")
    assert {:error, _} = Hold.set("r1\n", "x")
    assert {:error, _} = Hold.release("r1\n")
  end

  # REQ UP-10
  test "a hold shorter than one second is refused, not written as an empty marker" do
    assert {:error, _} = Hold.set("r1", "x", hours: 0.0001)
    assert Hold.all() == []
  end

  # REQ UP-10
  test "the boundaries of the hours: 72 is accepted and written as an active hold, 72.01 and 0 are refused" do
    assert {:ok, h} = Hold.set("r1", "x", hours: 72)
    assert h["expires"] - h["started"] == 72 * 3600
    assert [{:active, _}] = Hold.all()
    assert {:error, _} = Hold.set("r2", "x", hours: 72.01)
    assert {:error, _} = Hold.set("r2", "x", hours: 0)
  end

  # REQ UP-11
  test "a reason that is not valid text does not crash the command" do
    assert {:error, _} = Hold.set("r1", <<255, 254>>)
    assert Hold.all() == []
  end

  # REQ UP-10
  test "the command refuses a malformed number of hours and writes nothing" do
    err = capture_io(:stderr, fn -> assert Wiki.CLI.exec(["hold", "r1", "--hours", "abc", "-m", "x"]) == 2 end)
    assert err =~ "malformed"
    assert Hold.all() == []
  end
end

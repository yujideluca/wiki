defmodule Wiki.ArticleCssTest do
  use ExUnit.Case, async: true

  @css Path.expand("../../frontend/static/style.css", __DIR__)

  # REQ TB-1 cells have space, and a table that is too wide scrolls inside itself
  test "tables in an article can be read" do
    css = File.read!(@css)
    assert css =~ ~r/\.article table:not\(\.infobox table\) \{[^}]*display: block;[^}]*max-width: 100%;[^}]*overflow-x: auto;/
    assert css =~ ~r/\.article table:not\(\.infobox table\) :is\(th, td\) \{[^}]*padding: 6px 12px/
  end
end

require "application_system_test_case"

# Browser tier: the kit's copy buttons need studio-engine's controllers, which
# app/javascript/application.js loads on this page alone.
class MarketingKitSystemTest < ApplicationSystemTestCase
  test "a click on a colour copies it and says so" do
    visit "/marketing-kit"
    assert_selector "[data-marketing-kit]"
    first(".mkit-swatch-button").click

    assert_selector ".mkit-status", text: "Copied"
  end
end

require "test_helper"

# Component tier: studio-engine's kit page with Rantly's own logo, colours and
# typefaces (config/initializers/studio.rb, config.marketing_kit).
class MarketingKitTest < ActionDispatch::IntegrationTest
  test "the page shows Rantly's icon, colours and typefaces" do
    get "/marketing-kit"

    assert_response :success
    assert_select "title", /Marketing Kit/
    assert_select "h1", { text: "Marketing Kit", count: 1 }
    assert_select "[data-test=kit-logos] img[src^='/icon.svg']", 1
    assert_select "[data-test=kit-logos] a[download][href='/icon.png']", 1
    assert_select "[data-test=kit-colours] .mkit-hex", 5
    assert_select "[data-test=kit-type] .mkit-specimen[style*='font-family']", 2
  end

  test "every colour on the page is one the stylesheet paints" do
    css = Rails.root.join("app/assets/stylesheets/application.css").read.downcase
    get "/marketing-kit"

    css_select(".mkit-hex").map { |hex| hex.text.strip.downcase }.each { |hex| assert_includes css, hex }
  end

  test "the engine's sign-in and admin routes stay undrawn" do
    %w[/login /signup /admin /error_logs].each do |path|
      assert_raises(ActionController::RoutingError, path) { Rails.application.routes.recognize_path(path) }
    end
  end
end

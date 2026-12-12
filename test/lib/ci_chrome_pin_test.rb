# frozen_string_literal: true

# Guard: the system-test job installs a Chrome below 158. Chrome 158 rejects Capybara
# 3.40's teardown call (origin '*'), so every system test errors. The hub holds the same
# pin in its reusable-ci.yml; lift this one when the hub lifts its own.
require "minitest/autorun"
require "yaml"

class CiChromePinTest < Minitest::Test
  WORKFLOW = File.expand_path("../../.github/workflows/ci.yml", __dir__)
  FIRST_BROKEN_MAJOR = 158

  def test_the_system_test_job_pins_chrome_below_the_capybara_break
    steps = YAML.load_file(WORKFLOW, aliases: true).dig("jobs", "system-test", "steps")
    install = steps.index { |step| step["uses"].to_s.start_with?("browser-actions/setup-chrome") }
    run = steps.index { |step| step["run"].to_s.include?("test:system") }
    refute_nil install, "the system-test job installs no Chrome, so it floats with the runner image"
    assert_operator install, :<, run, "Chrome must be installed before the system tests run"

    version = steps[install].dig("with", "chrome-version").to_s
    assert_match(/\A\d+\z/, version, "setup-chrome floats on #{version.inspect}; pin a major")
    assert_operator version.to_i, :<, FIRST_BROKEN_MAJOR
  end

  # The runner image carries its own Chrome, which chromedriver finds here without PATH.
  def test_the_runners_own_chrome_is_replaced_by_the_pin
    assert_includes File.read(WORKFLOW), "/opt/google/chrome/chrome"
  end
end

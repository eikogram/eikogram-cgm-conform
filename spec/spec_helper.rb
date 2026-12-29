# frozen_string_literal: true

require "eikogram/cgm_conform"
require_relative "support/cgm_builder"
require_relative "support/cgm_fixtures"
require_relative "support/cleartext_fixtures"
require_relative "support/webcgm_fixtures"

RSpec.configure do |config|
  config.example_status_persistence_file_path = ".rspec_status"
  config.disable_monkey_patching!
  config.expect_with :rspec do |c|
    c.syntax = :expect
  end
end

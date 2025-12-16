# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)

require "reamaze_api"
require "minitest/autorun"

require_relative "support/mock_client"
require_relative "support/assert_api_request"
require_relative "support/assert_auto_pagination"

# Configure default test credentials
ReamazeAPI.config do |c|
  c.brand = "test-brand"
  c.login = "test@example.com"
  c.token = "test-token"
end

# frozen_string_literal: true

require "faraday/net_http_persistent"

module ReamazeAPI
  module Testing
    # Creates a mock client for testing with stubbed HTTP responses.
    #
    # @yield Block passed to Faraday::Adapter::Test::Stubs for defining stubs
    # @return [ReamazeAPI::Client] Client configured with test adapter
    #
    # @example
    #   client = ReamazeAPI::Testing.mock_client do
    #     get "/api/v1/conversations" do |env|
    #       [200, {}, '{"conversations": []}']
    #     end
    #   end
    #
    #   client.conversations.all # hits the mock API
    def self.mock_client(&block)
      stubs = Faraday::Adapter::Test::Stubs.new
      stubs.instance_exec(&block)

      ReamazeAPI.new do |faraday|
        faraday.builder.delete(Faraday::Adapter::NetHttpPersistent)
        faraday.builder.adapter(Faraday::Adapter::Test, stubs)
      end
    end
  end
end

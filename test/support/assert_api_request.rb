# frozen_string_literal: true

Minitest::Mock.class_eval do
  def respond_to_missing?(name, include_all = false)
    @expected_calls.key?(name)
  end
end

Minitest::Assertions.class_eval do
  # Asserts that a block calls the API with expected parameters.
  #
  # @param method [Symbol] HTTP method (:get, :put, :post)
  # @param path [String] API path
  # @param params [Hash] Optional request parameters
  # @yield [ReamazeAPI::Client] Client instance for testing
  # @raise [MockExpectationError] If the assertion fails
  def assert_api_request(method, path, params = {})
    body = Struct.new(:body, :success?).new({}, true)
    args = [method.to_sym, path, params, {}]

    http = Minitest::Mock.new
    http.expect(:run_request, body, args)

    client = ReamazeAPI.new
    client.instance_variable_set(:@http, http)

    yield client

    assert_mock(http)
  end
end

Minitest::Expectation.class_eval do
  # Verify HTTP requests with expectation syntax.
  #
  # @example
  #   expect { |client| client.articles.all }.to_get "/api/v1/articles", {}
  #   expect { |client| client.articles.create(data) }.to_post "/api/v1/articles", data
  #   expect { |client| client.articles.update("slug", data) }.to_put "/api/v1/articles/slug", data
  %i[to_get to_put to_post].each do |method|
    define_method(method) do |*args|
      ctx.assert_api_request(method[3..].to_sym, *args) do |client|
        target.call(client) if target.is_a?(Proc)
      end
    end
  end
end

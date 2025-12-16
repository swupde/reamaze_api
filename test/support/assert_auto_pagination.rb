# frozen_string_literal: true

Minitest::Assertions.class_eval do
  # Asserts that the block auto-paginates API results correctly.
  # Tests both successful pagination and error handling.
  #
  # @param path [String] API path (e.g., "/api/v1/messages")
  # @yield [ReamazeAPI::Client] Client instance
  # @return [Boolean] True if auto-pagination works correctly
  def assert_auto_pagination(path, &block)
    assert_auto_pagination_success(path, &block)
    assert_auto_pagination_error(path, &block)
  end

  private

  def assert_auto_pagination_success(path)
    resource = path.split("/").last.to_sym

    client = ReamazeAPI::Testing.mock_client do
      get(path) do |env|
        output = { page_count: 3 }
        page = JSON.parse(env.body).fetch("page", 1)

        output[resource] = [{ slug: "#{resource}-p#{page}-1" }]
        output[resource] << { slug: "#{resource}-p#{page}-2" } unless page == 3

        [200, {}, output.to_json]
      end
    end

    results = yield(client)
    collection = results[:payload][resource]

    expected = [
      { slug: "#{resource}-p1-1" },
      { slug: "#{resource}-p1-2" },
      { slug: "#{resource}-p2-1" },
      { slug: "#{resource}-p2-2" },
      { slug: "#{resource}-p3-1" }
    ]

    assert_equal(expected, collection)
  end

  def assert_auto_pagination_error(path)
    resource = path.split("/").last.to_sym

    client = ReamazeAPI::Testing.mock_client do
      get(path) do |env|
        output = { page_count: 3 }
        page = JSON.parse(env.body).fetch("page", 1)

        if page == 1
          code = 200
          output[resource] = [{ slug: "#{resource}-p#{page}-1" }]
          output = output.to_json
        else
          code = 404
          output = "404 not found"
        end

        [code, {}, output]
      end
    end

    results = yield(client)

    error = ReamazeAPI::Error.from_response(
      method: :get,
      url: client.http.build_url(path),
      status: 404,
      body: "404 not found"
    )

    expected = {
      success: false,
      payload: {
        error: error.class.name,
        message: error.to_s
      }
    }

    assert_equal(expected, results)
  end
end

Minitest::Expectation.class_eval do
  # Verify auto-pagination with expectation syntax.
  #
  # @example
  #   expect { |client| client.conversations.all(auto_paginate: true) }.to_auto_paginate "/api/v1/conversations"
  def to_auto_paginate(path)
    ctx.assert_auto_pagination(path) do |client|
      target.call(client) if target.is_a?(Proc)
    end
  end
end

# frozen_string_literal: true

require "faraday"
require "faraday/net_http_persistent"
require "uri"

module ReamazeAPI
  class Client
    # Middleware that raises ReamazeAPI::Error for HTTP 4xx/5xx responses
    class RaiseErrorMiddleware < Faraday::Middleware
      def on_complete(env)
        error = ReamazeAPI::Error.from_response(env)
        raise error if error
      end
    end

    HTTP_METHODS = %i[get put post].freeze
    API_URL = "https://%<brand>s.reamaze.com/api/v1"

    attr_reader :http

    # Creates a new Client instance.
    #
    # @param brand [String] Brand name (subdomain from your Reamaze URL)
    # @param login [String] Reamaze login email
    # @param token [String] Reamaze API token
    # @yield [Faraday::Builder] Optional block for customizing middleware
    def initialize(brand:, login:, token:)
      @url = URI.parse(format(API_URL, brand:))

      @http = Faraday.new(url: @url, ssl: { verify: true }) do |builder|
        builder.request :authorization, :basic, login, token
        builder.request :json
        builder.response :json
        builder.use RaiseErrorMiddleware
        builder.adapter :net_http_persistent
        yield builder if block_given?
      end
    end

    # API Resources
    def articles      = @articles      ||= Article.new(self)
    def channels      = @channels      ||= Channel.new(self)
    def contacts      = @contacts      ||= Contact.new(self)
    def conversations = @conversations ||= Conversation.new(self)
    def messages      = @messages      ||= Message.new(self)

    # Submits an HTTP request to the API.
    #
    # @param method [Symbol] HTTP method (:get, :post, :put)
    # @param path [String] API path (without /api/v1 prefix)
    # @param params [Hash] Parameters for the request
    # @return [Hash] Response with :success and :payload keys
    def commit(method:, path:, params: {})
      full_path = "#{@url.path}#{path}"
      response = @http.run_request(method, full_path, params, {})

      { success: response.success?, payload: Utils.symbolize_hash(response.body) }
    rescue ReamazeAPI::Error => e
      raise if ReamazeAPI.config.exceptions

      Utils.error_hash(e)
    end

    # Fetches paginated results, optionally auto-paginating through all pages.
    #
    # @param path [String] API path
    # @param resource [Symbol] Resource name in response (e.g., :messages)
    # @param params [Hash] Request parameters (supports :auto_paginate)
    # @return [Hash] Combined response with all pages if auto_paginate is true
    def paginate(path, resource, params = {})
      params = Utils.symbolize_hash(params)
      auto_paginate = params.delete(:auto_paginate)
      output = get(path, params)
      page = params.fetch(:page, 1)
      success = output[:success]
      payload = output[:payload]
      page_count = payload[:page_count]

      if success && auto_paginate && page_count && page_count > page
        more = paginate(path, resource, params.merge(page: page.next, auto_paginate: true))

        if more[:success] && more[:payload]
          payload[resource].concat(more[:payload][resource])
        else
          output[:success] = false
          output[:payload] = more[:payload]
        end
      end

      output
    end

    # Define get, put, post helper methods
    HTTP_METHODS.each do |method|
      define_method(method) do |path, params = {}|
        commit(method:, path:, params:)
      end
    end
  end
end

# frozen_string_literal: true

require "forwardable"

module ReamazeAPI
  # Base class for API resources.
  # Delegates HTTP methods to the client for easy API access.
  class Resource
    extend Forwardable

    def_delegators :@client, :paginate, *Client::HTTP_METHODS

    # @param client [ReamazeAPI::Client] API client instance
    def initialize(client)
      @client = client
    end
  end
end

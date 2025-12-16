# frozen_string_literal: true

module ReamazeAPI
  # Channel resource for managing support channels.
  # @see https://www.reamaze.com/api/get_channels
  class Channel < Resource
    # Lists all channels.
    #
    # @param params [Hash] Query parameters
    # @option params [Boolean] :auto_paginate Fetch all pages automatically
    # @return [Hash] Response with :success and :payload keys
    def all(params = {})
      paginate("/channels", :channels, params)
    end

    # Retrieves a single channel.
    #
    # @param slug [String] Channel slug
    # @return [Hash] Response with :success and :payload keys
    def find(slug)
      get("/channels/#{slug}")
    end
  end
end

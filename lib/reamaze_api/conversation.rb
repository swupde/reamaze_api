# frozen_string_literal: true

module ReamazeAPI
  # Conversation resource for managing support conversations.
  # @see https://www.reamaze.com/api/get_conversations
  class Conversation < Resource
    # Lists all conversations.
    #
    # @param params [Hash] Query parameters
    # @option params [Boolean] :auto_paginate Fetch all pages automatically
    # @return [Hash] Response with :success and :payload keys
    def all(params = {})
      paginate("/conversations", :conversations, params)
    end

    # Retrieves a single conversation.
    #
    # @param slug [String] Conversation slug
    # @return [Hash] Response with :success and :payload keys
    def find(slug)
      get("/conversations/#{slug}")
    end

    # Creates a new conversation on behalf of a customer.
    #
    # @param params [Hash] Conversation attributes
    # @return [Hash] Response with :success and :payload keys
    def create(params)
      post("/conversations", params)
    end
  end
end

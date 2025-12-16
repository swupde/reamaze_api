# frozen_string_literal: true

module ReamazeAPI
  # Message resource for managing conversation messages.
  # @see https://www.reamaze.com/api/get_messages
  class Message < Resource
    # Lists messages, optionally filtered by conversation.
    #
    # @param params [Hash] Query parameters
    # @option params [String] :conversation_slug Filter by conversation
    # @option params [Boolean] :auto_paginate Fetch all pages automatically
    # @return [Hash] Response with :success and :payload keys
    def all(params = {})
      params = Utils.symbolize_hash(params)
      path = message_path(params.delete(:conversation_slug))
      paginate(path, :messages, params)
    end

    # Creates a new message in a conversation.
    #
    # @param params [Hash] Message attributes
    # @option params [String] :conversation_slug Required conversation slug
    # @return [Hash] Response with :success and :payload keys
    def create(params)
      params = Utils.symbolize_hash(params)
      slug = params.delete(:conversation_slug)

      raise KeyError, "key not found: :conversation_slug" unless slug

      post(message_path(slug), params)
    rescue KeyError => e
      Utils.error_hash(e)
    end

    private

    def message_path(conversation_slug = nil)
      conversation_slug ? "/conversations/#{conversation_slug}/messages" : "/messages"
    end
  end
end

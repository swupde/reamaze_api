# frozen_string_literal: true

module ReamazeAPI
  # Contact resource for managing customer contacts.
  # @see https://www.reamaze.com/api/get_contacts
  class Contact < Resource
    # Lists all contacts.
    #
    # @param params [Hash] Query parameters
    # @option params [Boolean] :auto_paginate Fetch all pages automatically
    # @return [Hash] Response with :success and :payload keys
    def all(params = {})
      paginate("/contacts", :contacts, params)
    end

    # Creates a new contact.
    #
    # @param params [Hash] Contact attributes
    # @return [Hash] Response with :success and :payload keys
    def create(params)
      post("/contacts", params)
    end

    # Updates an existing contact.
    #
    # @param slug [String] Contact slug (email address)
    # @param params [Hash] Contact attributes to update
    # @return [Hash] Response with :success and :payload keys
    def update(slug, params)
      put("/contacts/#{slug}", params)
    end
  end
end

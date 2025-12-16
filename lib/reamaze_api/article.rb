# frozen_string_literal: true

module ReamazeAPI
  # Knowledge base article resource.
  # @see https://www.reamaze.com/api/get_articles
  class Article < Resource
    # Lists all articles, optionally filtered by topic.
    #
    # @param params [Hash] Query parameters
    # @option params [String] :topic Filter by topic slug
    # @option params [Boolean] :auto_paginate Fetch all pages automatically
    # @return [Hash] Response with :success and :payload keys
    def all(params = {})
      params = Utils.symbolize_hash(params)
      path = articles_path(params.delete(:topic))
      paginate(path, :articles, params)
    end

    # Retrieves a single article.
    #
    # @param slug [String] Article slug
    # @return [Hash] Response with :success and :payload keys
    def find(slug)
      get("/articles/#{slug}")
    end

    # Creates a new article.
    #
    # @param params [Hash] Article attributes
    # @option params [String] :topic Optional topic slug
    # @return [Hash] Response with :success and :payload keys
    def create(params)
      params = Utils.symbolize_hash(params)
      post(articles_path(params.delete(:topic)), params)
    end

    # Updates an existing article.
    #
    # @param slug [String] Article slug
    # @param params [Hash] Article attributes to update
    # @return [Hash] Response with :success and :payload keys
    def update(slug, params)
      put("/articles/#{slug}", params)
    end

    private

    def articles_path(topic_slug = nil)
      topic_slug ? "/topics/#{topic_slug}/articles" : "/articles"
    end
  end
end

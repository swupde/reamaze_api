# frozen_string_literal: true

require_relative "utils/hash_keys"

module ReamazeAPI
  module Utils
    module_function

    # Recursively symbolizes all keys in the given hash.
    #
    # @param hash [Hash] Input hash with any key types
    # @return [Hash] New hash with all keys converted to symbols
    def symbolize_hash(hash)
      HashKeys.deep_symbolize_keys(hash)
    end

    # Builds a standardized error response hash.
    #
    # @param exception [Exception] The exception to wrap
    # @return [Hash] Error response with :success and :payload keys
    def error_hash(exception)
      {
        success: false,
        payload: {
          error: exception.class.name,
          message: exception.message
        }
      }
    end
  end
end

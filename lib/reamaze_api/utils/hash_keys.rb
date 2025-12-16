# frozen_string_literal: true

module ReamazeAPI
  module Utils
    # Deep hash key transformation utilities.
    # Ruby 3.x has transform_keys built-in, but not deep variants.
    module HashKeys
      class << self
        # Recursively symbolizes all keys in a hash.
        #
        # @param object [Hash, Array, Object] The object to transform
        # @return [Hash, Array, Object] Transformed object with symbolized keys
        def deep_symbolize_keys(object)
          deep_transform_keys(object) { |key| key.to_sym rescue key }
        end

        private

        def deep_transform_keys(object, &block)
          case object
          when Hash
            object.each_with_object({}) do |(key, value), result|
              result[yield(key)] = deep_transform_keys(value, &block)
            end
          when Array
            object.map { |element| deep_transform_keys(element, &block) }
          else
            object
          end
        end
      end
    end
  end
end

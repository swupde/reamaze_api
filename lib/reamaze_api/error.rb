# frozen_string_literal: true

module ReamazeAPI
  # Base error class for all Reamaze API errors.
  # Provides detailed error messages including HTTP method, URL, status, and response body.
  class Error < StandardError
    # Creates an appropriate error instance from an HTTP response.
    #
    # @param response [Faraday::Env] HTTP response
    # @return [ReamazeAPI::Error, nil] Error instance or nil for successful responses
    def self.from_response(response)
      klass = case response[:status].to_i
              when 403      then Forbidden
              when 404      then NotFound
              when 422      then UnprocessableEntity
              when 429      then TooManyRequests
              when 400..499 then ClientError
              when 500..599 then ServerError
              end

      klass&.new(response)
    end

    # @param response [Faraday::Env, nil] HTTP response
    def initialize(response = nil)
      @response = response
      super(build_message)
    end

    private

    def build_message
      return unless @response

      message = +"#{@response[:method].to_s.upcase} #{@response[:url]}: #{@response[:status]}"
      message << "\n\nBODY: #{@response[:body].inspect}" if @response[:body]
      message
    end
  end

  # Raised on HTTP 4xx client errors
  class ClientError < Error; end

  # Raised on HTTP 403 (authentication failure)
  class Forbidden < ClientError; end

  # Raised on HTTP 404 (resource not found)
  class NotFound < ClientError; end

  # Raised on HTTP 422 (validation error)
  class UnprocessableEntity < ClientError; end

  # Raised on HTTP 429 (rate limit exceeded)
  class TooManyRequests < ClientError; end

  # Raised on HTTP 5xx server errors
  class ServerError < Error; end
end

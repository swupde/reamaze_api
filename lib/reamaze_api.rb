# frozen_string_literal: true

require_relative "reamaze_api/version"
require_relative "reamaze_api/utils"
require_relative "reamaze_api/error"
require_relative "reamaze_api/client"
require_relative "reamaze_api/resource"
require_relative "reamaze_api/article"
require_relative "reamaze_api/channel"
require_relative "reamaze_api/contact"
require_relative "reamaze_api/conversation"
require_relative "reamaze_api/message"

module ReamazeAPI
  # Configuration struct for API credentials
  Config = Struct.new(:brand, :login, :token, :exceptions, keyword_init: true)

  class << self
    # Returns the global configuration instance.
    # Yields the config if a block is given.
    def config
      @config ||= Config.new
      yield @config if block_given?
      @config
    end

    # Creates a new API client instance.
    #
    # Credentials can be passed directly or configured globally via `.config`.
    # Direct credentials take precedence over global configuration.
    #
    # @param brand [String] Brand name (subdomain from your Reamaze URL)
    # @param login [String] Reamaze login email
    # @param token [String] Reamaze API token
    # @yield [Faraday::Connection] Optional block for customizing the HTTP client
    # @return [ReamazeAPI::Client]
    # @raise [ArgumentError] if required credentials are missing
    def new(brand: config.brand, login: config.login, token: config.token, &block)
      Client.new(brand:, login:, token:, &block)
    end
  end
end

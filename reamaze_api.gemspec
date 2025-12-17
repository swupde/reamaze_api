# frozen_string_literal: true

require_relative "lib/reamaze_api/version"

Gem::Specification.new do |spec|
  spec.name          = "reamaze_api"
  spec.version       = ReamazeAPI::VERSION
  spec.authors       = ["Joshua Priddle", "swupde"]
  spec.email         = ["jpriddle@me.com"]
  spec.license       = "MIT"

  spec.summary       = "Reamaze API client"
  spec.description   = "A modern Ruby client for the Reamaze API. Fork of the archived itspriddle/reamaze_api."
  spec.homepage      = "https://github.com/swupde/reamaze_api"

  spec.metadata = {
    "homepage_uri"      => spec.homepage,
    "source_code_uri"   => spec.homepage,
    "changelog_uri"     => "#{spec.homepage}/blob/main/CHANGELOG.md",
    "bug_tracker_uri"   => "#{spec.homepage}/issues",
    "rubygems_mfa_required" => "true"
  }

  spec.files         = Dir["lib/**/*", "README.md", "LICENSE", "CHANGELOG.md"]
  spec.require_paths = ["lib"]

  spec.required_ruby_version = ">= 3.1"

  spec.add_dependency "faraday", ">= 2.1", "< 3"
  spec.add_dependency "faraday-net_http_persistent", "~> 2.0"
end

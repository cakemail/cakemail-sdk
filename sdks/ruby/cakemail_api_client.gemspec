# frozen_string_literal: true

require_relative "lib/gemconfig"

Gem::Specification.new do |spec|
  spec.name = "cakemail_api_client"
  spec.version = CakemailApiClient::Gemconfig::VERSION
  spec.authors = CakemailApiClient::Gemconfig::AUTHORS
  spec.email = CakemailApiClient::Gemconfig::EMAIL
  spec.summary = CakemailApiClient::Gemconfig::SUMMARY
  spec.description = CakemailApiClient::Gemconfig::DESCRIPTION
  spec.homepage = CakemailApiClient::Gemconfig::HOMEPAGE
  spec.required_ruby_version = ">= 2.7.0"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = CakemailApiClient::Gemconfig::SOURCE_CODE_URI
  spec.metadata["changelog_uri"] = CakemailApiClient::Gemconfig::CHANGELOG_URI
  spec.files = Dir.glob("lib/**/*")
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]
  spec.add_dependency "async-http-faraday", ">= 0.0", "< 1.0"
  spec.add_dependency "faraday", ">= 1.10", "< 3.0"
  spec.add_dependency "faraday-net_http", ">= 1.0", "< 4.0"
  spec.add_dependency "faraday-retry", ">= 1.0", "< 3.0"
end

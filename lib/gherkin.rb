# frozen_string_literal: true

require_relative "gherkin/version"
require_relative "gherkin/options"
require_relative "gherkin/feature_reader"
require_relative "config"

# Main module for the Gherkin CLI application
module Gherkin
  # Base error class for Gherkin
  class Error < StandardError; end

  # Entry point for the CLI
  def self.call(args = ARGV)
    options = Gherkin::Options.new.parse(args)
    return puts(options.help_text) if options.help_requested

    run(options)
  rescue FeatureReader::Error => e
    warn "Error: #{e.message}"
    exit 1
  end

  def self.run(options)
    options.api_key ||= ENV.fetch("GHERKIN_API_KEY", nil)
    options.apply_defaults
    missing = options.validate
    return warn_and_exit(missing) if missing.any?

    config = Config.new(**options.to_h.slice(:url, :feature, :api_key, :provider, :model))
    puts FeatureReader.new.read(config.feature)
  end
  private_class_method :run

  def self.warn_and_exit(missing)
    raise Error, missing.map { |param| "Param #{param} is missed" }.join("\n")
  end
  private_class_method :warn_and_exit
end

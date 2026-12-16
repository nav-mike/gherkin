# frozen_string_literal: true

require_relative "gherkin/version"
require_relative "gherkin/options"

# Main module for the Gherkin CLI application
module Gherkin
  # Base error class for Gherkin
  class Error < StandardError; end

  DEFAULTS = {
    provider: "openrouter",
    model: "nvidia/nemotron-3-ultra-550b-a55b:free"
  }.freeze

  # Entry point for the CLI
  def self.call(args = ARGV)
    options = Gherkin::Options.new.parse(args)
    return puts(options.help_text) if options.help_requested

    apply_defaults(options)
    missing = options.validate
    return warn_and_exit(missing) if missing.any?

    puts options
  end

  def self.apply_defaults(options)
    options.provider ||= DEFAULTS[:provider]
    options.model ||= DEFAULTS[:model]
    options.api_key ||= ENV.fetch("GHERKIN_API_KEY", nil)
  end
  private_class_method :apply_defaults

  def self.warn_and_exit(missing)
    warn missing.map { |param| "Param #{param} is missed" }.join("\n")
    exit 1
  end
  private_class_method :warn_and_exit
end

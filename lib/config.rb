# frozen_string_literal: true

module Gherkin
  # Default configuration values for the CLI.
  module Config
    DEFAULTS = {
      provider: "openrouter",
      model: "nvidia/nemotron-3-ultra-550b-a55b:free"
    }.freeze
  end
end

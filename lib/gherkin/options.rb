# frozen_string_literal: true

require "optparse"

module Gherkin
  # Parses command-line options for the Gherkin CLI
  class Options < Struct.new(:url, :feature, :api_key, :provider, :model, :help_requested)
    REQUIRED_PARAMS = %i[url feature api_key].freeze
    DEFAULT_PROVIDER = "openrouter"
    DEFAULT_MODEL = "nvidia/nemotron-3-ultra-550b-a55b:free"

    def initialize
      super(nil, nil, nil, nil, nil, false)
    end

    def parse(args)
      parser = build_parser
      parser.parse!(args)
      self
    end

    def validate
      REQUIRED_PARAMS.select { |param| send(param).nil? || send(param).empty? }
    end

    def apply_defaults
      self.provider ||= DEFAULT_PROVIDER
      self.model ||= DEFAULT_MODEL
      self
    end

    def to_s
      members[0..-2].map { |param| "#{param}: \"#{send(param)}\"" }.join("\n")
    end

    def help_text
      @help_text ||= build_parser.help
    end

    private

    def build_parser
      OptionParser.new do |opts|
        opts.banner = "Usage: gherkin [options]"
        define_options(opts)
      end
    end

    def define_options(opts)
      opts.on("--url URL", "URL to test") { |v| self.url = v }
      opts.on("--feature FEATURE", "Path to feature file") { |v| self.feature = v }
      opts.on("--api_key KEY", "API key") { |v| self.api_key = v }
      opts.on("--provider PROVIDER", "LLM provider") { |v| self.provider = v }
      opts.on("--model MODEL", "LLM model") { |v| self.model = v }
      opts.on("-h", "--help", "Show this help") do
        self.help_requested = true
      end
    end
  end
end

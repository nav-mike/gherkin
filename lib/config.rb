# frozen_string_literal: true

module Gherkin
  # Resolved application configuration built from command-line options.
  Config = Struct.new(:url, :feature, :api_key, :provider, :model, keyword_init: true) do
    def to_s
      members.map { |param| "#{param}: \"#{public_send(param)}\"" }.join("\n")
    end
  end
end

# frozen_string_literal: true

module Gherkin
  Feature = Struct.new(:filename, :content) do
    def to_s
      "#{filename}:\n#{"-" * filename.length}\n#{content}"
    end
  end
end

# frozen_string_literal: true

require_relative "feature"

module Gherkin
  # Reads feature files and returns their filename and contents.
  class FeatureReader
    class Error < StandardError; end
    class FileNotFoundError < Error; end
    class EmptyFileError < Error; end

    def initialize(file_api: File)
      @file_api = file_api
    end

    def read(filename)
      raise FileNotFoundError, "file \"#{filename}\" is not found" unless @file_api.exist?(filename)

      content = @file_api.read(filename)
      raise EmptyFileError, "file \"#{filename}\" is empty" if content.empty?

      Feature.new(filename, content)
    end
  end
end

# frozen_string_literal: true

require "test_helper"
require "tempfile"

describe Gherkin do
  it "should have version" do
    _(Gherkin::VERSION).wont_be_nil
  end

  it "prints help when requested" do
    stdout, stderr = capture_io { Gherkin.call(["--help"]) }

    _(stdout).must_include "Usage: gherkin [options]"
    _(stderr).must_be_empty
  end

  it "reads and prints the feature file when the API key comes from the environment" do
    previous_api_key = ENV.fetch("GHERKIN_API_KEY", nil)
    ENV["GHERKIN_API_KEY"] = "environment-secret"

    Tempfile.create(["login", ".feature"]) do |file|
      file.write("Feature: Login\n")
      file.flush

      stdout, stderr = capture_io do
        Gherkin.call(["--url", "https://example.com", "--feature", file.path])
      end

      _(stdout).must_include "#{file.path}:"
      _(stdout).must_include "Feature: Login"
      _(stderr).must_be_empty
    end
  ensure
    ENV["GHERKIN_API_KEY"] = previous_api_key
  end

  it "reports a missing feature file to stderr and exits unsuccessfully" do
    _stdout, stderr = capture_io do
      error = _(proc do
        Gherkin.call(["--url", "https://example.com", "--feature", "missing.feature", "--api_key", "secret"])
      end).must_raise SystemExit

      _(error.status).must_equal 1
    end

    _(stderr).must_equal "Error: file \"missing.feature\" is not found\n"
  end

  it "reports an empty feature file to stderr and exits unsuccessfully" do
    Tempfile.create(["empty", ".feature"]) do |file|
      _stdout, stderr = capture_io do
        error = _(proc do
          Gherkin.call(["--url", "https://example.com", "--feature", file.path, "--api_key", "secret"])
        end).must_raise SystemExit

        _(error.status).must_equal 1
      end

      _(stderr).must_equal "Error: file \"#{file.path}\" is empty\n"
    end
  end

  it "raises an error listing missing required parameters" do
    error = _ { Gherkin.call([]) }.must_raise Gherkin::Error

    _(error.message).must_equal "Param url is missed\nParam feature is missed\nParam api_key is missed"
  end
end

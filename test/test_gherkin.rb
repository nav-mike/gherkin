# frozen_string_literal: true

require "test_helper"

describe Gherkin do
  it "should have version" do
    _(Gherkin::VERSION).wont_be_nil
  end

  it "prints help when requested" do
    stdout, stderr = capture_io { Gherkin.call(["--help"]) }

    _(stdout).must_include "Usage: gherkin [options]"
    _(stderr).must_be_empty
  end

  it "prints options with defaults and the API key from the environment" do
    previous_api_key = ENV.fetch("GHERKIN_API_KEY", nil)
    ENV["GHERKIN_API_KEY"] = "environment-secret"

    stdout, stderr = capture_io do
      Gherkin.call(["--url", "https://example.com", "--feature", "login.feature"])
    end

    _(stdout).must_include 'api_key: "environment-secret"'
    _(stdout).must_include 'provider: "openrouter"'
    _(stdout).must_include 'model: "nvidia/nemotron-3-ultra-550b-a55b:free"'
    _(stderr).must_be_empty
  ensure
    ENV["GHERKIN_API_KEY"] = previous_api_key
  end

  it "uses explicitly provided provider and model values" do
    stdout, = capture_io do
      Gherkin.call(["--url", "https://example.com", "--feature", "login.feature",
                    "--api_key", "secret", "--provider", "openai", "--model", "gpt-test"])
    end

    _(stdout).must_include 'provider: "openai"'
    _(stdout).must_include 'model: "gpt-test"'
  end

  it "reports missing required parameters and exits unsuccessfully" do
    _stdout, stderr = capture_io do
      error = _(proc { Gherkin.call([]) }).must_raise SystemExit
      _(error.status).must_equal 1
    end

    _(stderr).must_equal "Param url is missed\nParam feature is missed\nParam api_key is missed\n"
  end
end

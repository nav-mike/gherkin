# frozen_string_literal: true

require "test_helper"

describe Gherkin::Options do
  before do
    @options = Gherkin::Options.new
  end

  it "starts with empty values and help disabled" do
    _(@options.url).must_be_nil
    _(@options.feature).must_be_nil
    _(@options.api_key).must_be_nil
    _(@options.provider).must_be_nil
    _(@options.model).must_be_nil
    _(@options.help_requested).must_equal false
  end

  it "parses supported command line options" do
    args = ["--url", "https://example.com", "--feature", "login.feature",
            "--api_key", "secret", "--provider", "openai", "--model", "gpt-test"]

    result = @options.parse(args)

    _(result).must_equal @options
    _(@options.url).must_equal "https://example.com"
    _(@options.feature).must_equal "login.feature"
    _(@options.api_key).must_equal "secret"
    _(@options.provider).must_equal "openai"
    _(@options.model).must_equal "gpt-test"
    _(args).must_be_empty
  end

  it "marks help as requested" do
    @options.parse(["--help"])

    _(@options.help_requested).must_equal true
  end

  it "validates required parameters and allows optional parameters to be absent" do
    _(@options.validate).must_equal %i[url feature api_key]

    @options.url = "https://example.com"
    @options.feature = "login.feature"
    @options.api_key = "secret"

    _(@options.validate).must_be_empty
  end

  it "treats empty required parameter values as missing" do
    @options.url = ""
    @options.feature = "login.feature"
    @options.api_key = "secret"

    _(@options.validate).must_equal [:url]
  end

  it "formats option values without including the help flag" do
    @options.url = "https://example.com"
    @options.feature = "login.feature"
    @options.api_key = "secret"
    @options.provider = "openai"
    @options.model = "gpt-test"
    @options.help_requested = true

    _(@options.to_s).must_equal <<~TEXT.chomp
      url: "https://example.com"
      feature: "login.feature"
      api_key: "secret"
      provider: "openai"
      model: "gpt-test"
    TEXT
  end

  it "provides help text with the usage and available options" do
    help = @options.help_text

    _(help).must_include "Usage: gherkin [options]"
    _(help).must_include "--url URL"
    _(help).must_include "--feature FEATURE"
    _(help).must_include "--api_key KEY"
    _(help).must_include "--provider PROVIDER"
    _(help).must_include "--model MODEL"
    _(help).must_include "-h, --help"
  end
end

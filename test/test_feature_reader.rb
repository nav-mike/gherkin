# frozen_string_literal: true

require "test_helper"

describe Gherkin::FeatureReader do
  before do
    @file_api = Minitest::Mock.new
    @reader = Gherkin::FeatureReader.new(file_api: @file_api)
  end

  it "returns a feature containing the filename and file content" do
    @file_api.expect(:exist?, true, ["login.feature"])
    @file_api.expect(:read, "Feature: Login\n", ["login.feature"])

    feature = @reader.read("login.feature")

    _(feature).must_be_kind_of Gherkin::Feature
    _(feature.filename).must_equal "login.feature"
    _(feature.content).must_equal "Feature: Login\n"
    _(feature.to_s).must_equal "login.feature:\n-------------\nFeature: Login\n"
    @file_api.verify
  end

  it "raises a not found error when the file does not exist" do
    @file_api.expect(:exist?, false, ["missing.feature"])

    error = _ { @reader.read("missing.feature") }.must_raise Gherkin::FeatureReader::FileNotFoundError

    _(error.message).must_equal "file \"missing.feature\" is not found"
    @file_api.verify
  end

  it "raises an empty file error when the content is empty" do
    @file_api.expect(:exist?, true, ["empty.feature"])
    @file_api.expect(:read, "", ["empty.feature"])

    error = _ { @reader.read("empty.feature") }.must_raise Gherkin::FeatureReader::EmptyFileError

    _(error.message).must_equal "file \"empty.feature\" is empty"
    @file_api.verify
  end
end

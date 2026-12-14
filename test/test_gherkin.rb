# frozen_string_literal: true

require "test_helper"

describe Gherkin do
  it "should have version" do
    _(Gherkin::VERSION).wont_be_nil
  end
end

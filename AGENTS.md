# AGENTS.md

This file provides guidance to coding agents when working with code in this repository.

## Project

Gherkin is a Ruby gem and CLI tool. It is an AI agent that runs end-to-end tests on web pages. The agent reads a Gherkin `.feature` file, gives the feature to an LLM, and lets the LLM drive a Selenium browser through tool calls until the LLM returns a test result.

## Commands

- `bin/setup` — install dependencies (`bundle install`).
- `bundle exec rake` — run the default task: tests, then RuboCop.
- `bundle exec rake test` — run all tests.
- `bundle exec ruby -Ilib -Itest test/test_gherkin.rb` — run one test file.
- `bundle exec ruby -Ilib -Itest test/test_gherkin.rb -n test_that_it_has_a_version_number` — run one test.
- `bundle exec rubocop` — lint. Add `-a` to apply safe autocorrections.
- `bin/console` — open IRB with the gem loaded.

## Task workflow

- After completing a task, run the relevant tests and the linter (`bundle exec rake test` and `bundle exec rubocop`). Report any checks that could not be run or that failed.
- Never create a commit. For large tasks, make the work in small, atomic changes so each part is easy to review; leave committing to the user.

## Toolchain and conventions

- Ruby `>= 4.0` (see `gherkin.gemspec` and `TargetRubyVersion` in `.rubocop.yml`).
- Tests use Minitest (`Minitest::Test`), not RSpec. Test files are `test/test_*.rb` and start with `require "test_helper"`.
- RuboCop enables `NewCops` and the `rubocop-minitest` and `rubocop-rake` plugins. Use double quotes for all strings.
- Every Ruby file starts with `# frozen_string_literal: true`.
- The project does not use RBS type signatures. A recent commit removed them.
- Runtime libraries are in the `Gemfile`, not in the gemspec: `ruby_llm` (LLM client) and `selenium-webdriver` (browser control).

## Architecture

The target flow is in `doc/sequence.puml` (image: `doc/sequence.png`):

1. The user runs `gherkin`.
2. Gherkin reads the feature file and loads the page with Selenium.
3. Gherkin sends the feature to the LLM.
4. Loop: the LLM requests a tool. Gherkin runs the tool against the website through Selenium. Gherkin sends the new page state back to the LLM as the tool result.
5. The LLM returns the test result. Gherkin shows the result to the user.

## Product requirements

PRDs are in `doc/prds/`. Read the related PRD before you implement a feature.

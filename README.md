# Gherkin

Gherkin is an AI agent for end-to-end testing web pages using gherkin features and selenium.

TODO: Delete this and the text below, and describe your gem

Welcome to your new gem! In this directory, you'll find the files you need to be able to package up your Ruby library into a gem. Put your Ruby code in the file `lib/gherkin`. To experiment with that code, run `bin/console` for an interactive prompt.

## Project architecture

### Sequence diagram

![Sequence](https://github.com/nav-mike/gherkin/blob/main/doc/sequence.png "Sequence diagram")

## Installation

TODO: Replace `UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG` with your gem name right after releasing it to RubyGems.org. Please do not do it earlier due to security reasons. Alternatively, replace this section with instructions to install your gem from git if you don't plan to release to RubyGems.org.

Install the gem and add to the application's Gemfile by executing:

```bash
bundle add UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG
```

If bundler is not being used to manage dependencies, install the gem by executing:

```bash
gem install UPDATE_WITH_YOUR_GEM_NAME_IMMEDIATELY_AFTER_RELEASE_TO_RUBYGEMS_ORG
```

## Usage

Run Gherkin with a page URL and a feature file:

```bash
gherkin --url="https://www.selenium.dev/selenium/web/web-form.html" \
  --feature="features/check_title.feature" \
  --api_key="openrouter-api-key"
```

Set `GHERKIN_API_KEY` in the environment to provide the API key without the
`--api_key` option:

```bash
export GHERKIN_API_KEY="openrouter-api-key"
gherkin --url="https://www.selenium.dev/selenium/web/web-form.html" \
  --feature="features/check_title.feature"
```

The provider defaults to `openrouter`, and the model defaults to
`nvidia/nemotron-3-ultra-550b-a55b:free`. Override either with `--provider` or
`--model`. Run `gherkin --help` to see the available options. The CLI currently
prints the feature file contents; it does not execute the feature yet. Missing
or empty feature files are reported as errors.

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake test` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`. To release a new version, update the version number in `version.rb`, and then run `bundle exec rake release`, which will create a git tag for the version, push git commits and the created tag, and push the `.gem` file to [rubygems.org](https://rubygems.org).

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/[USERNAME]/gherkin.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

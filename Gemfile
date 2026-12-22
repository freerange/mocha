# frozen_string_literal: true

source 'https://rubygems.org'

gemspec

group :development do
  gem 'benchmark'
  gem 'introspection', '~> 0.0.1'
  gem 'minitest'
  gem 'rake'

  if ENV['MOCHA_GENERATE_DOCS']
    gem 'irb'
    gem 'rdoc'
    gem 'redcarpet'
    gem 'yard'
  end
end

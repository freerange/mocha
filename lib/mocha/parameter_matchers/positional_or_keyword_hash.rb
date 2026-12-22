# frozen_string_literal: true

require 'mocha/configuration'
require 'mocha/deprecation'
require 'mocha/ruby_version'
require 'mocha/parameter_matchers/base_methods'
require 'mocha/parameter_matchers/has_entries'

module Mocha
  module ParameterMatchers
    # @private
    class PositionalOrKeywordHash
      include BaseMethods

      def initialize(expected_value, expectation, last_expected_value)
        @expected_value = expected_value
        @expectation = expectation
        @last_expected_value = last_expected_value
      end

      def matches?(actual_values)
        actual_value, is_last_actual_value = extract_actual_value(actual_values)

        if !matches_entries_exactly?(actual_value)
          false
        elsif is_last_actual_value
          matches_last_actual_value?(actual_value)
        else
          true
        end
      end

      def mocha_inspect
        @expected_value.mocha_inspect
      end

      private

      def matches_entries_exactly?(actual_value)
        HasEntries.new(@expected_value, exact: true).matches?([actual_value])
      end

      def matches_last_actual_value?(actual_value)
        same_type_of_hash?(actual_value, @expected_value) || last_expected_value_is_positional_hash?
      end

      def last_expected_value_is_positional_hash?
        @last_expected_value && !ruby2_keywords_hash?(@expected_value)
      end

      def extract_actual_value(actual_values)
        [actual_values.shift, actual_values.empty?]
      end

      def same_type_of_hash?(actual, expected)
        ruby2_keywords_hash?(actual) == ruby2_keywords_hash?(expected)
      end

      def ruby2_keywords_hash?(hash)
        hash.is_a?(Hash) && ::Hash.ruby2_keywords_hash?(hash)
      end
    end
  end
end

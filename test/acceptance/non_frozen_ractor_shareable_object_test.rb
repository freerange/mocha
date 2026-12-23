# frozen_string_literal: true

require File.expand_path('acceptance_test_helper', __dir__)

class NonFrozenRactorShareableObjectTest < Mocha::TestCase
  include AcceptanceTestHelper

  def setup
    setup_acceptance_test
  end

  def teardown
    teardown_acceptance_test
  end

  def test_should_stub_method
    test_result = run_as_test do
      ENV.stubs(:key?).with('MOCHA_KEY').returns(true)
      assert ENV.key?('MOCHA_KEY')
    end
    assert_passed(test_result)
    assert_equal false, ENV.key?('MOCHA_KEY')
  end

  def test_should_expect_method
    test_result = run_as_test do
      ENV.expects(:key?).with('MOCHA_KEY')
    end
    assert_failed(test_result)
  end

  def test_should_unstub_method
    test_result = run_as_test do
      ENV.stubs(:key?).with('MOCHA_KEY').returns(true)
      ENV.unstub(:key?)
      assert_equal false, ENV.key?('MOCHA_KEY')
    end
    assert_passed(test_result)
  end
end

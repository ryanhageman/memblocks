require "minitest/autorun"
require_relative "../../lib/memory_block_errors/invalid_shortname"

class InvalidShortnameTest < Minitest::Test
  # ----------------------------
  # Error Message
  # ----------------------------
  def test_default_message
    value = "BadShortname"
    expected = MemoryBlockErrors::InvalidShortname.default_message(value)

    assert_equal expected, MemoryBlockErrors::InvalidShortname.new(value: value).message
  end

  # ----------------------------
  # Attributes
  # ----------------------------
  def test_field_attribute_is_set
    error = MemoryBlockErrors::InvalidShortname.new(value: "BadShortname")

    assert_equal :shortname, error.field
  end

  def test_value_attribute_is_set
    error = MemoryBlockErrors::InvalidShortname.new(value: "BadShortname")

    assert_equal "BadShortname", error.value
  end

  # ----------------------------
  # Raises an Error
  # ----------------------------
  def test_error_can_be_raised
    value = "BadShortname"
    raised = false
    begin
      raise MemoryBlockErrors::InvalidShortname.new(value: value)
    rescue MemoryBlockErrors::InvalidShortname => e
      raised = true

      expected = MemoryBlockErrors::InvalidShortname.default_message(value)
      assert_equal expected, e.message
    end

    assert raised
  end
end

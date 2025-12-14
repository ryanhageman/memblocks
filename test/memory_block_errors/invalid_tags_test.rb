require "minitest/autorun"
require_relative "../../lib/memory_block_errors/invalid_tags"

class InvalidTagsTest < Minitest::Test
  # ----------------------------
  # Error Message
  # ----------------------------
  def test_default_message
    expected = MemoryBlockErrors::InvalidTags.default_message(["BadTag"])

    assert_equal expected, MemoryBlockErrors::InvalidTags.new(value: ["BadTag"]).message
  end

  # ----------------------------
  # Attributes
  # ----------------------------
  def test_field_attribute_is_set
    error = MemoryBlockErrors::InvalidTags.new(value: ["BadTag"])

    assert_equal :tags, error.field
  end

  def test_value_attribute_is_set
    error = MemoryBlockErrors::InvalidTags.new(value: ["BadTag"])

    assert_equal ["BadTag"], error.value
  end

  # ----------------------------
  # Raises an Error
  # ----------------------------
  def test_error_can_be_raised
    raised = false
    begin
      raise MemoryBlockErrors::InvalidTags.new(value: ["BadTag"])
    rescue MemoryBlockErrors::InvalidTags => e
      raised = true

      expected = MemoryBlockErrors::InvalidTags.default_message(["BadTag"])
      assert_equal expected, e.message
    end

    assert raised
  end
end

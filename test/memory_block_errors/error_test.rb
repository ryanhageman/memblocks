require "minitest/autorun"
require_relative "../../lib/memory_block_errors/error"

class MemoryBlockErrorTest < Minitest::Test
  # ----------------------------
  # Attributes
  # ----------------------------
  def test_field_attribute_is_set
    error = MemoryBlockErrors::Error.new(field: :title)

    assert_equal :title, error.field
  end

  def test_value_attribute_is_set
    error = MemoryBlockErrors::Error.new(field: :title, value: "some value")

    assert_equal "some value", error.value
  end

  # ----------------------------
  # Raises an Error
  # ----------------------------
  def test_error_can_be_raised
    raised = false
    begin
      raise MemoryBlockErrors::Error.new("Custom message", field: :title, value: "some value")
    rescue MemoryBlockErrors::Error => error
      raised = true

      assert_equal "Custom message", error.message
      assert_equal :title, error.field
      assert_equal "some value", error.value
    end

    assert raised
  end
end

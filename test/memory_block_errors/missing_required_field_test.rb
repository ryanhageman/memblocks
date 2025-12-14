require "minitest/autorun"
require_relative "../../lib/memory_block_errors/missing_required_field"

class MissingRequiredFieldTest < Minitest::Test
  # ----------------------------
  # Error Message
  # ----------------------------
  def test_default_message_for_title
    expected = MemoryBlockErrors::MissingRequiredField.default_message(:title)

    assert_equal expected, MemoryBlockErrors::MissingRequiredField.default_message(:title)
  end

  def test_default_message_for_project
    expected = MemoryBlockErrors::MissingRequiredField.default_message(:project)

    assert_equal expected, MemoryBlockErrors::MissingRequiredField.default_message(:project)
  end

  # ----------------------------
  # Attributes
  # ----------------------------
  def test_field_attribute_is_set
    error = MemoryBlockErrors::MissingRequiredField.new(field: :title)

    assert_equal :title, error.field
  end

  def test_value_attribute_is_set
    error = MemoryBlockErrors::MissingRequiredField.new(field: :title, value: "some value")

    assert_equal "some value", error.value
  end

  # ----------------------------
  # Raises an Error
  # ----------------------------
  def test_error_can_be_raised
    raised = false
    begin
      raise MemoryBlockErrors::MissingRequiredField.new(field: :title)
    rescue MemoryBlockErrors::MissingRequiredField => error
      raised = true

      assert_equal MemoryBlockErrors::MissingRequiredField.default_message(:title), error.message
    end

    assert raised
  end
end

require "minitest/autorun"
require_relative "../lib/memory_block"

class MemoryBlockTest < Minitest::Test
  # ----------------------------
  # Helpers
  # ----------------------------

  def valid_attributes(overrides = {})
    {
      project: "base",
      type: "MemoryBlock",
      title: "Valid Block",
      tags: ["example"],
      content: "Some content"
    }.merge(overrides)
  end

  # ----------------------------
  # Initialization
  # ----------------------------

  def test_initializes_all_required_fields
    attrs = valid_attributes
    block = MemoryBlock.new(**attrs)

    assert_equal attrs[:project], block.project
    assert_equal attrs[:type], block.type
    assert_equal attrs[:title], block.title
    assert_equal attrs[:tags], block.tags
    assert_equal attrs[:content], block.content
  end

  # ----------------------------
  # Required Field Validations
  # ----------------------------

  def test_validate_project_checks_for_missing_project
    error = assert_raises MemoryBlockErrors::MissingRequiredField do
      MemoryBlock.new(**valid_attributes(project: ""))
    end

    assert_equal :project, error.field
    assert_equal "", error.value
  end

  def test_validate_type_checks_for_missing_type
    error = assert_raises MemoryBlockErrors::MissingRequiredField do
      MemoryBlock.new(**valid_attributes(type: ""))
    end

    assert_equal :type, error.field
    assert_equal "", error.value
  end

  def test_validate_title_checks_for_missing_title
    error = assert_raises MemoryBlockErrors::MissingRequiredField do
      MemoryBlock.new(**valid_attributes(title: ""))
    end

    assert_equal :title, error.field
    assert_equal "", error.value
  end

  # ----------------------------
  # Tags Validation
  # ----------------------------

  def test_normalizes_nil_tags_to_empty_array
    block = MemoryBlock.new(**valid_attributes(tags: nil))

    assert_equal [], block.tags
  end

  def test_single_valid_tag
    block = MemoryBlock.new(**valid_attributes(tags: ["validtag"]))

    assert_equal ["validtag"], block.tags
  end

  def test_multiple_valid_tags
    block = MemoryBlock.new(**valid_attributes(tags: ["tag1", "tag2", "tag3"]))

    assert_equal ["tag1", "tag2", "tag3"], block.tags
  end

  def test_invalid_tag_with_space
    error = assert_raises MemoryBlockErrors::InvalidTags do
      MemoryBlock.new(**valid_attributes(tags: ["valid", "bad tag"]))
    end

    assert_equal ["valid", "bad tag"], error.value
  end

  def test_invalid_tag_uppercase
    error = assert_raises MemoryBlockErrors::InvalidTags do
      MemoryBlock.new(**valid_attributes(tags: ["valid", "BadTag"]))
    end

    assert_equal ["valid", "BadTag"], error.value
  end

  def test_invalid_tag_non_string
    error = assert_raises MemoryBlockErrors::InvalidTags do
      MemoryBlock.new(**valid_attributes(tags: ["valid", 123]))
    end

    assert_equal ["valid", 123], error.value
  end

  # ----------------------------
  # Shortname Validation
  # ----------------------------

  def test_validate_shortname_checks_formatting
    error = assert_raises MemoryBlockErrors::InvalidShortname do
      MemoryBlock.new(**valid_attributes(shortname: "_Bad shORt!na-me "))
    end

    assert_equal :shortname, error.field
    assert_equal "_Bad shORt!na-me ", error.value
  end

  def test_validate_shortname_leading_trailing_underscores
    ["_badname", "badname_"].each do |bad|
      error = assert_raises MemoryBlockErrors::InvalidShortname do
        MemoryBlock.new(**valid_attributes(shortname: bad))
      end

      assert_equal :shortname, error.field
      assert_equal bad, error.value
    end
  end

  def test_validate_shortname_double_underscores_inside
    error = assert_raises MemoryBlockErrors::InvalidShortname do
      MemoryBlock.new(**valid_attributes(shortname: "bad__name"))
    end

    assert_equal :shortname, error.field
    assert_equal "bad__name", error.value
  end

  def test_validate_shortname_with_uppercase
    error = assert_raises MemoryBlockErrors::InvalidShortname do
      MemoryBlock.new(**valid_attributes(shortname: "BadName"))
    end

    assert_equal :shortname, error.field
    assert_equal "BadName", error.value
  end

  def test_validate_shortname_with_spaces
    error = assert_raises MemoryBlockErrors::InvalidShortname do
      MemoryBlock.new(**valid_attributes(shortname: "bad name"))
    end

    assert_equal :shortname, error.field
    assert_equal "bad name", error.value
  end

  # ----------------------------
  # Shortname Generation
  # ----------------------------

  def test_uses_provided_shortname_when_given
    block = MemoryBlock.new(**valid_attributes(shortname: "custom_shortname"))

    assert_equal "custom_shortname", block.shortname
  end

  def test_auto_generates_shortname_from_title
    block = MemoryBlock.new(**valid_attributes(title: "Auto Shortname"))

    assert_equal "auto_shortname", block.shortname
    assert_match(/\A[a-z0-9]+(?:_[a-z0-9]+)*\z/, block.shortname)
  end

  def test_title_with_only_invalid_characters
    error = assert_raises MemoryBlockErrors::InvalidShortname do
      MemoryBlock.new(**valid_attributes(title: "!@#$%"))
    end

    assert_equal :shortname, error.field
    assert_equal "", error.value
  end

  def test_title_with_mixed_case_numbers_punctuation
    block = MemoryBlock.new(**valid_attributes(title: "My Block 123!"))

    assert_equal "my_block_123", block.shortname
  end

  # ----------------------------
  # Combined Invalid Attributes
  # ----------------------------

  def test_multiple_invalid_attributes_raises_first_error
    error = assert_raises MemoryBlockErrors::MissingRequiredField do
      MemoryBlock.new(**valid_attributes(project: "", title: "", shortname: "BAD_NAME"))
    end

    assert_equal :project, error.field
  end
end

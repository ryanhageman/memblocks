require "minitest/autorun"
require_relative "../lib/memory_block"

class MemoryBlockTest < Minitest::Test
  # ----------------------------
  # Initialization
  # ----------------------------

  def test_initializes_all_required_fields
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "Complete Block",
      tags: ["example", "test"],
      content: "Full content"
    )

    assert_equal "base", block.project
    assert_equal "MemoryBlock", block.type
    assert_equal "Complete Block", block.title
    assert_equal ["example", "test"], block.tags
    assert_equal "Full content", block.content
  end

  # ----------------------------
  # Shortname behavior
  # ----------------------------

  def test_uses_provided_shortname_when_given
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "Test Block",
      tags: ["example"],
      content: "Some content",
      shortname: "custom_shortname"
    )

    assert_equal "custom_shortname", block.shortname
  end

  def test_auto_generates_shortname_from_title
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "Auto Shortname",
      tags: ["example"],
      content: "Some content"
      # shortname omitted
    )

    assert_equal "auto_shortname", block.shortname
  end

  def test_generated_shortname_has_expected_format
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "My Cool Block!",
      tags: ["example"],
      content: "Some content"
      # shortname omitted
    )

    shortname = block.shortname

    assert_equal shortname, shortname.downcase, "Shortname should be lowercase"
    assert_includes shortname, "_", "Spaces should become underscores"
    refute_match(/\A_/, shortname, "Shortname should not start with an underscore")
    refute_match(/_\z/, shortname, "Shortname should not end with an underscore")
  end

  # ----------------------------
  # Shortname edge cases
  # ----------------------------

  def test_shortname_with_multiple_spaces
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "My   Cool   Block",
      tags: ["example"],
      content: "Content"
    )

    assert_equal "my_cool_block", block.shortname
  end

  def test_shortname_with_leading_and_trailing_spaces
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "  Leading and Trailing  ",
      tags: ["example"],
      content: "Content"
    )

    assert_equal "leading_and_trailing", block.shortname
  end

  def test_shortname_with_punctuation
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "Hello, World!",
      tags: ["example"],
      content: "Content"
    )

    assert_equal "hello_world", block.shortname
  end

  def test_shortname_with_already_snake_case
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "already_snake_case",
      tags: ["example"],
      content: "Content"
    )

    assert_equal "already_snake_case", block.shortname
  end

  def test_shortname_with_camel_case
    block = MemoryBlock.new(
      project: "base",
      type: "MemoryBlock",
      title: "CamelCaseBlock",
      tags: ["example"],
      content: "Content"
    )

    assert_equal "camelcaseblock", block.shortname
  end
end

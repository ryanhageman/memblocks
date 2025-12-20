# frozen_string_literal: true

require "minitest/autorun"
require "tmpdir"
require "fileutils"

require_relative "../lib/markdown_serializer"
require_relative "../lib/memory_block"

class MarkdownSerializerTest < Minitest::Test
  # ----------------------------
  # Setup / Teardown
  # ----------------------------

  def setup
    @tmp_dir = Dir.mktmpdir

    @original_path = MarkdownSerializer::STORAGE_PATH
    MarkdownSerializer.send(:remove_const, :STORAGE_PATH)
    MarkdownSerializer.const_set(:STORAGE_PATH, @tmp_dir)
  end

  def teardown
    MarkdownSerializer.send(:remove_const, :STORAGE_PATH)
    MarkdownSerializer.const_set(:STORAGE_PATH, @original_path)

    FileUtils.remove_entry(@tmp_dir) if Dir.exist?(@tmp_dir)
  end

  # ----------------------------
  # Helpers
  # ----------------------------

  def valid_attributes(overrides = {})
    {
      project: "base",
      type: "Memory Block",
      title: "My Block",
      tags: [],
      content: "Hello world"
    }.merge(overrides)
  end

  def write_file(name, contents)
    File.write(File.join(@tmp_dir, name), contents)
  end

  # ----------------------------
  # load_all
  # ----------------------------

  def test_load_all_returns_empty_blocks_when_no_files_exist
    blocks, _errors = MarkdownSerializer.load_all

    assert_equal [], blocks
  end

  def test_load_all_returns_no_errors_when_no_files_exist
    _blocks, errors = MarkdownSerializer.load_all

    assert_equal [], errors
  end

  def test_load_all_loads_valid_markdown_files
    write_file(
      "valid.md",
      <<~MD
        ---
        project: base
        type: Memory Block
        title: First Block
        ---
        Hello world
      MD
    )

    blocks, _errors = MarkdownSerializer.load_all

    assert_equal 1, blocks.size
  end

  def test_load_all_returns_error_for_invalid_file
    write_file("invalid.md", "no yaml here")

    _blocks, errors = MarkdownSerializer.load_all

    assert_equal 1, errors.size
  end

  def test_load_all_error_includes_file_name
    write_file("invalid.md", "no yaml here")

    _blocks, errors = MarkdownSerializer.load_all

    assert_equal "invalid.md", errors.first[:file]
  end

  def test_load_all_error_includes_exception
    write_file("invalid.md", "no yaml here")

    _blocks, errors = MarkdownSerializer.load_all

    assert_kind_of Exception, errors.first[:error]
  end

  def test_load_all_returns_valid_blocks_even_when_errors_exist
    write_file(
      "valid.md",
      <<~MD
        ---
        project: base
        type: Memory Block
        title: Valid Block
        ---
        Good content
      MD
    )

    write_file("invalid.md", "no yaml here")

    blocks, _errors = MarkdownSerializer.load_all

    assert_equal 1, blocks.size
  end

  def test_load_all_creates_storage_directory_if_missing
    FileUtils.remove_entry(@tmp_dir)

    blocks, _errors = MarkdownSerializer.load_all

    assert_equal [], blocks
  end

  # ----------------------------
  # write
  # ----------------------------

  def test_write_creates_a_new_file
    block = MemoryBlock.new(**valid_attributes)

    MarkdownSerializer.write(block)

    files = Dir.glob(File.join(@tmp_dir, "*.md"))

    assert_equal 1, files.size
  end

  def test_write_derives_filename_from_block_identity
    block = MemoryBlock.new(**valid_attributes)

    MarkdownSerializer.write(block)

    path = File.join(@tmp_dir, "base_memory_block_my_block.md")

    assert File.exist?(path)
  end

  def test_write_overwrites_existing_file
    block = MemoryBlock.new(**valid_attributes(content: "Original content"))
    MarkdownSerializer.write(block)

    updated = MemoryBlock.new(**valid_attributes(content: "Updated content"))
    MarkdownSerializer.write(updated)

    contents = File.read(File.join(@tmp_dir, "base_memory_block_my_block.md"))

    assert_includes contents, "Updated content"
  end

  # ----------------------------
  # delete
  # ----------------------------

  def test_delete_removes_existing_file
    block = MemoryBlock.new(**valid_attributes)

    MarkdownSerializer.write(block)
    MarkdownSerializer.delete(block)

    path = File.join(@tmp_dir, "base_memory_block_my_block.md")

    refute File.exist?(path)
  end

  def test_delete_does_nothing_if_file_does_not_exist
    block = MemoryBlock.new(**valid_attributes(title: "Nonexistent Block"))

    MarkdownSerializer.delete(block)

    assert true
  end
end

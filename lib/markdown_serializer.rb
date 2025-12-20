# frozen_string_literal: true

require "yaml"
require_relative "memory_block"

class MarkdownSerializer
  STORAGE_PATH = File.expand_path("~/.memblocks")

  def self.storage_path
    STORAGE_PATH
  end

  def self.load_all
    ensure_storage_path!

    blocks = []
    errors = []

    Dir.glob(File.join(storage_path, "*.md")).each do |path|
      blocks << load_file(path)
    rescue => error
      errors << {file: File.basename(path), error: error}
    end

    [blocks, errors]
  end

  def self.write(memory_block)
    ensure_storage_path!

    path = File.join(storage_path, filename(memory_block))

    File.write(path, file_contents(memory_block))
    nil
  end

  def self.delete(memory_block)
    path = File.join(storage_path, filename(memory_block))

    File.delete(path) if File.exist?(path)
    nil
  end

  # -- Private -------------------------------------------------------

  def self.ensure_storage_path!
    Dir.mkdir(storage_path) unless Dir.exist?(storage_path)
  end

  def self.filename(memory_block)
    type = memory_block.type
      .downcase
      .gsub(/[^a-z0-9]+/, "_")
      .gsub(/\A_+|_+\z/, "")

    "#{memory_block.project}_#{type}_#{memory_block.shortname}.md"
  end

  def self.file_contents(memory_block)
    yaml = {
      project: memory_block.project,
      type: memory_block.type,
      title: memory_block.title,
      shortname: memory_block.shortname
    }
    yaml[:tags] = memory_block.tags if memory_block.tags && !memory_block.tags.empty?

    contents = +"---\n"
    contents << YAML.dump(yaml)
    contents << "---\n\n"
    contents << memory_block.content.to_s
  end

  def self.load_file(path)
    raw = File.read(path)

    yaml, content = split_front_matter(raw)
    metadata = YAML.safe_load(yaml, symbolize_names: true)

    MemoryBlock.new(
      project: metadata[:project],
      type: metadata[:type],
      title: metadata[:title],
      shortname: metadata[:shortname],
      tags: metadata[:tags],
      content: content
    )
  end

  def self.split_front_matter(raw)
    unless raw.start_with?("---\n")
      raise "Missing YAML front matter"
    end

    parts = raw.split(/^---\s*$\n/, 3)
    raise "Invalid YAML front matter" unless parts.length >= 3

    [parts[1], parts[2]]
  end

  private_class_method :ensure_storage_path!, :filename, :file_contents, :load_file, :split_front_matter
end

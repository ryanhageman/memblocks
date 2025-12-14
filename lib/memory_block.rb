require_relative "memory_block_errors/error"
require_relative "memory_block_errors/missing_required_field"
require_relative "memory_block_errors/invalid_shortname"
require_relative "memory_block_errors/invalid_tags"

class MemoryBlock
  attr_reader :project, :type, :title, :tags, :shortname, :content

  REQUIRED_FIELDS = %i[project type title].freeze

  def initialize(project:, type:, title:, tags:, content:, shortname: nil)
    @project = project
    @type = type
    @title = title
    @tags = tags
    @content = content
    @shortname = shortname || generate_shortname

    validate_fields!
  end

  private

  def generate_shortname
    unpolished_shortname = title.downcase.strip
    unpolished_shortname = unpolished_shortname.gsub(/[^a-z0-9]+/, "_") # non-alphanumerics -> _
    unpolished_shortname = unpolished_shortname.gsub(/\A_+|_+\z/, "") # remove leading/trailing _
    unpolished_shortname.squeeze("_") # collapse multiple _
  end

  # ----------------------------
  # Validators
  # ----------------------------

  def validate_fields!
    validate_project!
    validate_type!
    validate_title!
    validate_shortname!
  end

  def validate_project!
    if missing?(project)
      raise MemoryBlockErrors::MissingRequiredField.new(field: :project, value: project)
    end
  end

  def validate_type!
    if missing?(type)
      raise MemoryBlockErrors::MissingRequiredField.new(field: :type, value: type)
    end
  end

  def validate_title!
    if missing?(title)
      raise MemoryBlockErrors::MissingRequiredField.new(field: :title, value: title)
    end
  end

  def validate_shortname!
    if invalid_shortname?
      raise MemoryBlockErrors::InvalidShortname.new(value: shortname)
    end
  end

  # ----------------------------
  # Conditionals
  # ----------------------------

  def missing?(value)
    value.nil? || value.strip.empty?
  end

  def invalid_shortname?
    !shortname.match?(shortname_regex)
  end

  def shortname_regex
    /\A[a-z0-9]+(?:_[a-z0-9]+)*\z/
  end
end

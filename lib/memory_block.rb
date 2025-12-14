class MemoryBlock
  attr_reader :project, :type, :title, :tags, :shortname, :content

  def initialize(project:, type:, title:, tags:, content:, shortname: nil)
    @project = project
    @type = type
    @title = title
    @tags = tags
    @content = content
    @shortname = shortname || generate_shortname
  end

  private

  def generate_shortname
    unpolished_shortname = title.downcase.strip
    unpolished_shortname = unpolished_shortname.gsub(/[^a-z0-9]+/, "_") # non-alphanumerics -> _
    unpolished_shortname = unpolished_shortname.gsub(/\A_+|_+\z/, "") # remove leading/trailing _
    unpolished_shortname.squeeze("_") # collapse multiple _
  end
end

require_relative "error"

module MemoryBlockErrors
  class InvalidTags < Error
    def initialize(value:, field: :tags)
      super(self.class.default_message(value), field: field, value: value)
    end

    def self.default_message(value)
      "Invalid tags: #{value.inspect}. Must be an array of lowercase strings without spaces."
    end
  end
end

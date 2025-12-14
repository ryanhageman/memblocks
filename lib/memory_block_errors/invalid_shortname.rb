require_relative "error"

module MemoryBlockErrors
  class InvalidShortname < Error
    def initialize(value:, field: :shortname)
      super(self.class.default_message(value), field: field, value: value)
    end

    def self.default_message(value)
      "Invalid shortname: '#{value}'. Must be lowercase snake_case with only letters, numbers, and underscores, no leading/trailing/consecutive underscores."
    end
  end
end

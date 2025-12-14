require_relative "error"

module MemoryBlockErrors
  class MissingRequiredField < Error
    def initialize(field:, value: nil)
      super(self.class.default_message(field), field: field, value: value)
    end

    def self.default_message(field)
      "Missing required field: #{field}"
    end
  end
end

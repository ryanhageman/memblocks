module MemoryBlockErrors
  class Error < StandardError
    attr_reader :field, :value

    def initialize(message = nil, field: nil, value: nil)
      @field = field
      @value = value

      super(message)
    end
  end
end

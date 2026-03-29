
class GlobalArray
  class << self
    def array
      @array ||= []
    end

    def clear_array
      @array = []
    end
  end
end

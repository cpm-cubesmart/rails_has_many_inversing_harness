class ApplicationRecord < ActiveRecord::Base
  self.abstract_class = true

  after_commit :add_local_array_to_global_array

  def local_array
    @local_array ||= []
  end

  def add_local_array_to_global_array
    local_array.each do |element|
      GlobalArray.array << [object_id, element]
    end
    @local_array = []
  end
end

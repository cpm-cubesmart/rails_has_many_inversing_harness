class Event < ApplicationRecord
  has_many :smses, inverse_of: :event, class_name: 'SMS'
  # has_many :smses, class_name: 'SMS'

  belongs_to :sms,
    foreign_key: :related_object_id,
    foreign_type: :related_object_type,
    polymorphic: true

end

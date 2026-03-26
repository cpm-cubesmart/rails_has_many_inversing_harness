class SMS < ApplicationRecord
  # inverse_of is required to trigger
  belongs_to :event, inverse_of: :smses

  validates_presence_of :event

  # has_many :sms_events,
  #   class_name: 'Event',
  #   as: :related_object
  # has_many :sms_events,
  #   foreign_key: :related_object_id,
  #   foreign_type: :related_object_type,
  #   as: :sms
end

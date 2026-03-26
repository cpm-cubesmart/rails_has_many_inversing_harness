class EventWithoutRelated < ApplicationRecord
  has_many :sms_without_relateds, inverse_of: :event_without_related, class_name: 'SMSWithoutRelated'
  belongs_to :sms_without_related
end

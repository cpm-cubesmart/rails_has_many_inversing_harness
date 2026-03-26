class SMSWithoutRelated < ApplicationRecord
  # inverse_of is required to trigger
  belongs_to :event_without_related, inverse_of: :sms_without_relateds
  validates_presence_of :event_without_related
end

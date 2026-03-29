class Event < ApplicationRecord
  belongs_to :sms
  has_many :smses, inverse_of: :event
end

class SMS < ApplicationRecord
  # inverse_of is required to trigger
  if HarnessScenario.inverse_of_on_sms_event?
    puts "SMS: belongs_to :event, inverse_of: :smses"
    belongs_to :event, inverse_of: :smses
  else
    puts "SMS: belongs_to :event"
    belongs_to :event
  end

  # can remove this and add optional: false above to trigger as well.
  if HarnessScenario.validate_sms_event_presence?
    puts "SMS: event presnce checked"
    validates_presence_of :event
  else
    puts "SMS: event presence not checked"
  end
end

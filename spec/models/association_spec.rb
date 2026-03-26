# spec/models/association_spec.rb
require 'rails_helper'
require 'pry'

RSpec.describe 'association behavior' do
  # describe 'with original associations: creating an SMS with same event twice' do
  #   it "should have same object_id" do
  #     sms = SMS.new

  #     sms_sent_event = Event.new(sms: sms)

  #     sms.event = sms_sent_event

  #     aggregate_failures "pre-save sms should be valid and have matching event object_id" do
  #       expect(sms.event.object_id).to eq sms_sent_event.object_id
  #     end

  #     sms_sent_event.save!

  #     aggregate_failures "post-save sms.event and sent_event should have same object_id" do
  #       expect(sms.event).to eq(sms_sent_event)
  #       expect(sms.event.id).to eq(sms_sent_event.id)
  #       expect(sms.event.equal?(sms_sent_event)).to eq(true) # in rails6 failing case
  #       expect(sms.event.object_id).to eq sms_sent_event.object_id
  #     end
  #   end
  # end

  describe 'with event.sms instead of event.related: creating an SMS with same event twice' do
    it "should have same object_id" do
      sms = SMSWithoutRelated.new

      sms_sent_event = EventWithoutRelated.new(sms_without_related: sms)

      sms.event_without_related = sms_sent_event

      aggregate_failures "pre-save sms should be valid and have matching event object_id" do
        expect(sms.event_without_related.object_id).to eq sms_sent_event.object_id
      end

      sms_sent_event.save!

      aggregate_failures "post-save sms.event and sent_event should have same object_id" do
        expect(sms.event_without_related).to eq(sms_sent_event)
        expect(sms.event_without_related.id).to eq(sms_sent_event.id)
        expect(sms.event_without_related.equal?(sms_sent_event)).to eq(true) # in rails6 failing case
        expect(sms.event_without_related.object_id).to eq sms_sent_event.object_id
      end
    end
  end
end

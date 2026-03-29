# spec/models/association_spec.rb
require 'rails_helper'
require 'pry'

RSpec.shared_examples "event and sms records have valid linkings" do
  let(:event_attributes) do
    { name: "EVENT1", sms: sms}
  end

  let(:sms_attributes) do
    { name: "SMS1", event: event }
  end

  it "sms has valid sms attributes" do
    expect(sms).to have_attributes(sms_attributes)
  end

  it "event has valid event attributes" do
    expect(event).to have_attributes(event_attributes)
  end

  it "sms.event keeps name and links to event" do
    expect(sms.event).to have_attributes(event_attributes)
  end

  it "event.sms keeps name and links to sms" do
    expect(event.sms).to have_attributes(sms_attributes)
  end
end

RSpec.describe 'association behavior' do
  describe 'creating an SMS with same event twice' do
    let!(:sms) { SMS.new(name: "SMS1") }
    let!(:event) do
      Event.new(name: "EVENT1", sms: sms).tap do |e|
        sms.event = e
      end
    end

    context "before the record is saved" do
      it "does not save sms or event, and they are linked together" do
        expect(event).to be_new_record
        expect(sms).to be_new_record
      end

      it_behaves_like "event and sms records have valid linkings"
    end

    context "after event.save!" do
      subject(:save_event) do
        sms.local_array << "SMS1 LOCAL"
        event.local_array << "EVENT1 LOCAL"
        event.save!
      end

      it "persists the records and runs after_commit on both records" do
        expect { save_event }.to(
          change(Event, :count).by(1) &
          change(SMS, :count).by(1) &
          change(GlobalArray.array, :count).by(2)
        )

        expect(GlobalArray.array).to contain_exactly(
          [sms.object_id, "SMS1 LOCAL"],
          [event.object_id, "EVENT1 LOCAL"]
        )
      end

      it_behaves_like "event and sms records have valid linkings" do
        before { save_event }
      end
    end

    context "calling sms.event.update after event.save!" do
      subject(:save_event_then_sms_event) do
        sms.local_array << "SMS1 LOCAL"
        event.local_array << "EVENT1 LOCAL"
        event.save!

        sms.event.local_array << "EVENT2 LOCAL"
        sms.event.name = "EVENT2"
        sms.event.save!
      end

      it "only creates the two records" do
        expect { save_event_then_sms_event }.to(
          change(Event, :count).by(1) &
          change(SMS, :count).by(1) &
          change(GlobalArray.array, :count).by(3)
        )
      end

      it "runs the post-commit hooks on both records" do
        save_event_then_sms_event
        expect(GlobalArray.array).to contain_exactly(
          [sms.object_id, "SMS1 LOCAL"],
          [event.object_id, "EVENT1 LOCAL"],
          [sms.event.object_id, "EVENT2 LOCAL"]
        )
      end

      it "updates the records" do
        save_event_then_sms_event
        sms.reload
        event.reload

        expect(sms).to have_attributes(name: "SMS1", event: event)
        expect(event).to have_attributes(name: "EVENT2", sms: sms)
      end
    end
  end
end
__END__

    context "after the record is saved" do
      it "should maintain circular relations" do
        object_ids = []
        ActiveRecord::Base.transaction do
          event = Event.new(name: "EVENT1", sms: sms)

          sms.event = event

          aggregate_failures "pre-save sms should be valid and have matching event object_id" do
            expect(sms.event.object_id).to eq event.object_id
          end

          event.save!

          aggregate_failures "post-save sms.event and sent_event should have same object_id" do
            expect(sms).to have_attributes(name: "SMS1", event: event)
            expect(event).to have_attributes(name: "EVENT1")

            expect(sms.event).to have_attributes(name: "EVENT1", sms: sms)
          end
        end
      end
    end
  end
end

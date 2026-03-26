class EventAndSMSWithoutPolySMS < ActiveRecord::Migration[5.2]
  def change
    create_table :sms_without_relateds do |t|
      t.references :event_without_related, foreign_key: false
      t.timestamps
    end

    create_table :event_without_relateds do |t|
      t.string :type
      t.references :sms_without_related, foreign_key: false
      t.timestamps
    end
  end
end

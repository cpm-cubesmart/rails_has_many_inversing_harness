class CreateSMSAndEvents < ActiveRecord::Migration[5.2]
  def change
    create_table :sms do |t|
      t.references :event, foreign_key: false
      t.timestamps
    end

    create_table :events do |t|
      t.string :type
      t.references :related_object, polymorphic: true
      t.timestamps
    end
  end
end

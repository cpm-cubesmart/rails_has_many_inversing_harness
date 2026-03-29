class CreateSMSAndEvents < ActiveRecord::Migration[5.2]
  def change
    create_table :smses do |t|
      t.string :name
      t.references :event, foreign_key: false
      t.timestamps
    end

    create_table :events do |t|
      t.string :name
      t.references :sms, foreign_key: false
      t.timestamps
    end

  end
end

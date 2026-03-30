class ParentChild < ActiveRecord::Migration[5.2]
  def change
    create_table :invoices do |t|
      t.references :parent_invoice, foreign_key: false
      t.timestamps
    end
  end
end

class Invoice < ApplicationRecord
  belongs_to :parent_invoice, :class_name => 'Invoice', :inverse_of => :children_invoices
  has_many :children_invoices, :class_name => 'Invoice', :foreign_key => :parent_invoice_id, :inverse_of => :parent_invoice
end

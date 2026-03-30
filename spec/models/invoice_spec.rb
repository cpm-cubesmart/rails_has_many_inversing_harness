require 'rails_helper'
require 'pry'

RSpec::Matchers.define_negated_matcher :not_change, :change

RSpec.describe 'parent-child association behavior' do
  let!(:parent_invoice) { Invoice.create }

  describe 'building a child invoice' do
    let!(:child_invoice) do
      Invoice.new(parent_invoice: parent_invoice)
    end

    context "before saving" do
      it "does not automatically add onto parent_invoice.children_invoice in memory" do
        expect(parent_invoice.children_invoices.size).to eq 0
      end
    end

    context "after updating the parent" do
      subject(:update_parent) do
        parent_invoice.updated_at = Time.now
        parent_invoice.save!
      end

      it "does not save the child" do
        expect { update_parent }.to(
          not_change(Invoice, :count) &
          not_change(child_invoice, :new_record?)
        )
      end
    end
  end
end


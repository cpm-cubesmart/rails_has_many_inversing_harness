# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 2026_03_30_172659) do

  create_table "events", force: :cascade do |t|
    t.string "name"
    t.integer "sms_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["sms_id"], name: "index_events_on_sms_id"
  end

  create_table "invoices", force: :cascade do |t|
    t.integer "parent_invoice_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["parent_invoice_id"], name: "index_invoices_on_parent_invoice_id"
  end

  create_table "smses", force: :cascade do |t|
    t.string "name"
    t.integer "event_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_smses_on_event_id"
  end

end

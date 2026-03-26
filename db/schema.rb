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

ActiveRecord::Schema.define(version: 2026_03_26_204003) do

  create_table "event_without_relateds", force: :cascade do |t|
    t.string "type"
    t.integer "sms_without_related_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["sms_without_related_id"], name: "index_event_without_relateds_on_sms_without_related_id"
  end

  create_table "events", force: :cascade do |t|
    t.string "type"
    t.string "related_object_type"
    t.integer "related_object_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["related_object_type", "related_object_id"], name: "index_events_on_related_object_type_and_related_object_id"
  end

  create_table "sms", force: :cascade do |t|
    t.integer "event_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_id"], name: "index_sms_on_event_id"
  end

  create_table "sms_without_relateds", force: :cascade do |t|
    t.integer "event_without_related_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["event_without_related_id"], name: "index_sms_without_relateds_on_event_without_related_id"
  end

end

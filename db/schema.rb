# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2025_12_21_182413) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"
  enable_extension "uuid-ossp"

  create_table "posts", force: :cascade do |t|
    t.text "body"
    t.datetime "created_at", null: false
    t.string "title"
    t.datetime "updated_at", null: false
  end

  create_table "projects", id: :text, force: :cascade do |t|
    t.date "created_date"
    t.text "name"
    t.text "status"
    t.date "target_date"
    t.text "tenant_id"
  end

  create_table "task", id: :text, force: :cascade do |t|
    t.text "assignee_id"
    t.text "created_by", null: false
    t.text "name"
    t.text "original_assigned_id", null: false
    t.text "project_id", null: false
    t.text "reason"
    t.text "resolution"
    t.text "status"
    t.text "tenant_id", null: false
  end

  create_table "tenants", id: :text, force: :cascade do |t|
    t.text "name"
  end

  create_table "users", id: :text, force: :cascade do |t|
    t.text "password", null: false
    t.text "role"
    t.text "tenant_id"
    t.text "username", null: false
  end
end

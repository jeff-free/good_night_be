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

ActiveRecord::Schema[8.1].define(version: 2025_08_16_043017) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "sleep_events", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.datetime "slept_at"
    t.datetime "updated_at", null: false
    t.bigint "user_id", null: false
    t.datetime "woke_at"
    t.index "((woke_at - slept_at))", name: "idx_sleep_duration", where: "((slept_at IS NOT NULL) AND (woke_at IS NOT NULL))"
    t.index "user_id, ((woke_at - slept_at))", name: "idx_user_sleep_duration", where: "((slept_at IS NOT NULL) AND (woke_at IS NOT NULL))"
    t.index ["created_at"], name: "index_sleep_events_on_created_at"
    t.index ["user_id"], name: "index_sleep_events_on_user_id"
  end

  create_table "user_followings", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "followee_id", null: false
    t.bigint "follower_id", null: false
    t.datetime "updated_at", null: false
    t.index ["followee_id"], name: "index_user_followings_on_followee_id"
    t.index ["follower_id"], name: "index_user_followings_on_follower_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "auth_token"
    t.datetime "created_at", null: false
    t.string "email_address", null: false
    t.string "name"
    t.string "password_digest", null: false
    t.datetime "updated_at", null: false
    t.index ["auth_token"], name: "index_users_on_auth_token", unique: true
    t.index ["email_address"], name: "index_users_on_email_address", unique: true
  end

  add_foreign_key "sleep_events", "users"
  add_foreign_key "user_followings", "users", column: "followee_id"
  add_foreign_key "user_followings", "users", column: "follower_id"
end

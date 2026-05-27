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

ActiveRecord::Schema[8.1].define(version: 2026_05_27_023000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "players", force: :cascade do |t|
    t.string "college_class", null: false
    t.datetime "created_at", null: false
    t.integer "draft_year", null: false
    t.string "first_name", null: false
    t.integer "height_in", null: false
    t.string "last_name", null: false
    t.string "position", null: false
    t.datetime "updated_at", null: false
    t.integer "weight_lb", null: false
    t.index ["last_name", "first_name"], name: "index_players_on_last_name_and_first_name"
  end

  create_table "scouting_reports", force: :cascade do |t|
    t.integer "bench_press_reps"
    t.integer "broad_jump_in"
    t.integer "confidence"
    t.datetime "created_at", null: false
    t.date "date_seen", null: false
    t.decimal "forty_yd_dash", precision: 4, scale: 2
    t.text "injuries"
    t.string "one_liner"
    t.text "overall_synopsis"
    t.bigint "player_id", null: false
    t.string "projected_pick", null: false
    t.text "projection"
    t.text "scheme_fit"
    t.text "strengths"
    t.decimal "ten_yard_split", precision: 4, scale: 2
    t.decimal "three_cone", precision: 4, scale: 2
    t.decimal "twenty_yd_shuttle", precision: 4, scale: 2
    t.datetime "updated_at", null: false
    t.integer "vertical_jump_in"
    t.text "weaknesses"
    t.index ["date_seen"], name: "index_scouting_reports_on_date_seen"
    t.index ["player_id"], name: "index_scouting_reports_on_player_id"
  end

  add_foreign_key "scouting_reports", "players"
end

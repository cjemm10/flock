class CreateScoutingReports < ActiveRecord::Migration[8.1]
  def change
    create_table :scouting_reports do |t|
      t.references :player, null: false, foreign_key: true
      t.text :injuries
      t.text :overall_synopsis
      t.text :strengths
      t.text :weaknesses
      t.text :scheme_fit
      t.text :projection
      t.string :projected_pick, null: false
      t.date :date_seen, null: false
      t.string :one_liner
      t.decimal :forty_yd_dash, precision: 4, scale: 2
      t.decimal :ten_yard_split, precision: 4, scale: 2
      t.integer :vertical_jump_in
      t.integer :broad_jump_in
      t.decimal :three_cone, precision: 4, scale: 2
      t.decimal :twenty_yd_shuttle, precision: 4, scale: 2
      t.integer :bench_press_reps
      t.integer :confidence

      t.timestamps
    end

    add_index :scouting_reports, :date_seen
  end
end

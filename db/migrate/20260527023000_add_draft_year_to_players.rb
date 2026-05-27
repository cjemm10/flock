class AddDraftYearToPlayers < ActiveRecord::Migration[8.1]
  def change
    add_column :players, :draft_year, :integer, null: false
  end
end

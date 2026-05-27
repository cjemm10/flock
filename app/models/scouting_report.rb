class ScoutingReport < ApplicationRecord
  belongs_to :player

  EDIT_WINDOW = 3.days

  PROJECTED_PICKS = [
    "Top 3",
    "Top 10",
    "Mid-First",
    "Late First",
    "Early 2nd",
    "Mid-Late 2nd",
    "3rd",
    "4th",
    "5th",
    "6th",
    "7th",
    "UDFA"
  ].freeze

  CONFIDENCE_VALUES = (20..80).step(5).to_a.freeze

  validates :player_id, :projected_pick, :date_seen, presence: true
  validates :projected_pick, inclusion: { in: PROJECTED_PICKS }
  validates :confidence, allow_nil: true, inclusion: { in: CONFIDENCE_VALUES }

  def editable?
    created_at >= EDIT_WINDOW.ago
  end
end

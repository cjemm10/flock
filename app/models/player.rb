class Player < ApplicationRecord
  has_many :scouting_reports, dependent: :destroy

  POSITIONS = %w[
    QB RB FB WR TE OT OG C
    DT DE EDGE LB OLB ILB
    CB NB FS SS S
    K P LS
  ].freeze

  validates :first_name, :last_name, :college_class, :position, :draft_year, presence: true
  validates :height_in, :weight_lb, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :draft_year, numericality: { only_integer: true, greater_than: 2000, less_than: 2100 }
  validates :position, inclusion: { in: POSITIONS }

  def full_name
    "#{first_name} #{last_name}"
  end

  def display_name
    "#{full_name} (#{position}, #{college_class})"
  end
end

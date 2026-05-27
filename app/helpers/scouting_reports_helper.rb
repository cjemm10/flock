module ScoutingReportsHelper
  def scouting_report_display(value)
    value.presence || "—"
  end

  def scouting_report_decimal(value)
    return "—" if value.blank?

    number_with_precision(value, precision: 2, strip_insignificant_zeros: true)
  end
end

class ScoutingReportsController < ApplicationController
  def index
    @scouting_reports = ScoutingReport.includes(:player).order(date_seen: :desc)
  end

  def new
    if params[:id].present?
      @scouting_report = find_editable_report
      return unless @scouting_report

      @editing = true
      @player_query = @scouting_report.player.display_name
    else
      @scouting_report = ScoutingReport.new(date_seen: Date.current)
      @editing = false
    end

    @players = Player.order(:last_name, :first_name)
  end

  def create
    @scouting_report = ScoutingReport.new(scouting_report_params)
    resolve_player_from_query if @scouting_report.player_id.blank?

    if @scouting_report.save
      redirect_to scouting_path, notice: "Scouting report submitted."
    else
      @editing = false
      @players = Player.order(:last_name, :first_name)
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @scouting_report = find_editable_report
    return unless @scouting_report

    resolve_player_from_query if @scouting_report.player_id.blank?

    if @scouting_report.update(scouting_report_params)
      redirect_to scouting_path, notice: "Scouting report updated."
    else
      @editing = true
      @player_query = params[:player_query].presence || @scouting_report.player.display_name
      @players = Player.order(:last_name, :first_name)
      render :new, status: :unprocessable_entity
    end
  end

  private

  def find_editable_report
    report = ScoutingReport.find_by(id: params[:id])

    unless report&.editable?
      redirect_to scouting_path, alert: edit_denied_message
      return nil
    end

    report
  end

  def edit_denied_message
    "This scouting report can no longer be edited (submitted more than 3 days ago)."
  end

  def scouting_report_params
    params.require(:scouting_report).permit(
      :player_id,
      :injuries,
      :overall_synopsis,
      :strengths,
      :weaknesses,
      :scheme_fit,
      :projection,
      :projected_pick,
      :date_seen,
      :one_liner,
      :forty_yd_dash,
      :ten_yard_split,
      :vertical_jump_in,
      :broad_jump_in,
      :three_cone,
      :twenty_yd_shuttle,
      :bench_press_reps,
      :confidence
    )
  end

  def resolve_player_from_query
    query = params[:player_query].to_s.strip
    return if query.blank?

    player = Player.find_by(id: query) ||
      Player.all.find { |p| p.display_name == query || p.full_name == query }

    @scouting_report.player_id = player&.id
  end
end

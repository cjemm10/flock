require "test_helper"

class ScoutingReportsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @player = players(:lamar)
    @report = scouting_reports(:zay_report)
  end

  test "scouting index" do
    get scouting_url
    assert_response :success
    assert_match @report.player.full_name, response.body
    assert_match dom_id(@report, :modal), response.body
    assert_match @report.overall_synopsis, response.body
  end

  test "new scouting report form" do
    get new_scouting_report_url
    assert_response :success
    assert_match "players_datalist", response.body
  end

  test "create scouting report" do
    assert_difference("ScoutingReport.count", 1) do
      post scouting_reports_url, params: {
        player_query: @player.display_name,
        scouting_report: {
          player_id: @player.id,
          injuries: "None",
          overall_synopsis: "Strong leader",
          strengths: "Accuracy",
          weaknesses: "Mobility",
          scheme_fit: "West Coast",
          projection: "Starter",
          projected_pick: "Top 10",
          date_seen: Date.current,
          one_liner: "High-floor passer",
          confidence: 65
        }
      }
    end

    assert_redirected_to scouting_url
  end

  test "edit scouting report within 3 days" do
    get new_scouting_report_url(id: @report.id)
    assert_response :success
    assert_match "Edit Scouting Report", response.body
    assert_match @report.player.display_name, response.body
  end

  test "cannot edit scouting report older than 3 days" do
    @report.update_columns(created_at: 4.days.ago)

    get new_scouting_report_url(id: @report.id)
    assert_redirected_to scouting_url
    assert_equal "This scouting report can no longer be edited (submitted more than 3 days ago).", flash[:alert]
  end

  test "update scouting report within 3 days" do
    patch scouting_report_url(id: @report.id), params: {
      player_query: @report.player.display_name,
      scouting_report: {
        player_id: @report.player_id,
        projected_pick: @report.projected_pick,
        date_seen: @report.date_seen,
        one_liner: "Updated one-liner"
      }
    }

    assert_redirected_to scouting_url
    assert_equal "Updated one-liner", @report.reload.one_liner
  end

  test "cannot update scouting report older than 3 days" do
    @report.update_columns(created_at: 4.days.ago)

    patch scouting_report_url(id: @report.id), params: {
      scouting_report: { one_liner: "Should not save" }
    }

    assert_redirected_to scouting_url
    assert_not_equal "Should not save", @report.reload.one_liner
  end

  test "scouting index shows edit button for recent reports" do
    get scouting_url
    assert_response :success
    assert_match new_scouting_report_path(id: @report.id), response.body
  end

  test "create scouting report resolves player from query" do
    assert_difference("ScoutingReport.count", 1) do
      post scouting_reports_url, params: {
        player_query: @player.display_name,
        scouting_report: {
          projected_pick: "3rd",
          date_seen: Date.current,
          one_liner: "Solid backup"
        }
      }
    end

    assert_redirected_to scouting_url
    assert_equal @player.id, ScoutingReport.order(:created_at).last.player_id
  end
end

require "test_helper"

class PlayersControllerTest < ActionDispatch::IntegrationTest
  setup do
    @player = players(:lamar)
  end

  test "manage players index" do
    get manage_players_url
    assert_response :success
    assert_match @player.full_name, response.body
  end

  test "new player form" do
    get new_player_url
    assert_response :success
  end

  test "create player" do
    assert_difference("Player.count", 1) do
      post players_url, params: {
        player: {
          first_name: "Tyler",
          last_name: "Huntley",
          height_in: 73,
          weight_lb: 196,
          college_class: "SR",
          position: "QB",
          draft_year: 2026
        }
      }
    end

    assert_redirected_to manage_players_url
  end

  test "edit player form" do
    get edit_player_url(@player)
    assert_response :success
  end

  test "update player" do
    patch player_url(@player), params: {
      player: { college_class: "SR" }
    }

    assert_redirected_to manage_players_url
    assert_equal "SR", @player.reload.college_class
  end

  test "destroy player" do
    assert_difference("Player.count", -1) do
      delete player_url(@player)
    end

    assert_redirected_to manage_players_url
  end
end

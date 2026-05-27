class PlayersController < ApplicationController
  def index
    @players = Player.order(:last_name, :first_name)
  end

  def new
    @player = Player.new
  end

  def create
    @player = Player.new(player_params)

    if @player.save
      redirect_to manage_players_path, notice: "Player created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @player = Player.find(params[:id])
  end

  def update
    @player = Player.find(params[:id])

    if @player.update(player_params)
      redirect_to manage_players_path, notice: "Player updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    Player.find(params[:id]).destroy
    redirect_to manage_players_path, notice: "Player deleted."
  end

  private

  def player_params
    params.require(:player).permit(:first_name, :last_name, :height_in, :weight_lb, :college_class, :position, :draft_year)
  end
end

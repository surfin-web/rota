class TripsController < ApplicationController
  before_action :authenticate_user!

  def index
    @trips = current_user.trips
  end

  def show
    @trip = current_user.trips.includes(chats: :user).find(params[:id])
  end
end

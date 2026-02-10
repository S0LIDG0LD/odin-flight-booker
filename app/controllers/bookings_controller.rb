class BookingsController < ApplicationController
  def new
    @flight = Flight.find(params[:flight_id])
    @passenger_count = params[:passengers].to_i

    puts "User selected Flight #{@flight.id} for #{@passenger_count} passengers."
  end

  def create
  end
end

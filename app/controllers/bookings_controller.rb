class BookingsController < ApplicationController
  def new
    @flight = Flight.find(params[:flight_id])
    @booking = Booking.new

    passenger_count = params[:passengers].to_i
    passenger_count = 1 if passenger_count == 0

    passenger_count.times { @booking.passengers.build }

    # puts "User selected Flight #{@flight.id} for #{@passenger_count} passengers."
  end

  def create
    
  end

  
end

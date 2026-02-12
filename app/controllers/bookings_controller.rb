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
    @booking = Booking.new(booking_params)

    if @booking.save
      redirect_to booking_path(@booking), notice: "Booking Confirmed!"
    else
      @flight = Flight.find(booking_params[:flight_id])
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @booking = Booking.find(params[:id])
    render :show
  end

  private

  def booking_params
    params.require(:booking).permit(
      :flight_id,
      passengers_attributes: [ :name, :email ]
    )
  end
end

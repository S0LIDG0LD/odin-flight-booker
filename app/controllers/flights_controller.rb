class FlightsController < ApplicationController
  def index
    @airport_options = Airport.all.map { |a| [ a.name, a.id ] }
    @passenger_options = [ 1, 2, 3, 4 ]

    @date_options = Flight.all.map { |f| [ f.start_datetime.strftime("%m/%d/%Y"), f.start_datetime.to_date ] }.uniq.sort

    if params[:departure_airport_id].present?
      @flights = Flight.where(
        departure_airport_id: params[:departure_airport_id],
        arrival_airport_id: params[:arrival_airport_id],
      )

      if params[:start_datetime].present?
        @flights = @flights.where(start_datetime: params[:start_datetime].to_date.all_day)
      end
    end
  end
end

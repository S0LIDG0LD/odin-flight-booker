class FlightsController < ApplicationController
  def index
    @airport_options = Airport.all.map { |a| [ a.name, a.id ] }

    dates = Flight.pluck(:start_datetime).map(&:to_date).uniq.sort

    @date_options = dates.map { |f| [ f.strftime("%d/%m/%Y"), f ] }

    @passenger_options = [ 1, 2, 3, 4 ]

    if params[:departure_airport_id].present?
      # @flights = Flight.where(
      #   departure_airport_id: params[:departure_airport_id],
      #   arrival_airport_id: params[:arrival_airport_id],
      # )

      @flights = Flight.search(params)

      # if params[:start_datetime].present?
      #   @flights = @flights.where(start_datetime: params[:start_datetime].to_date.all_day)
      # end
    else
      @flights = []
    end
  end
end

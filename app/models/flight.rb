class Flight < ApplicationRecord
  belongs_to :departure_airport, class_name: "Airport"
  belongs_to :arrival_airport, class_name: "Airport"

  has_many :bookings
  # this is to allow to find all passengers on a flight
  has_many :passengers, through: :bookings

  validates :start_datetime, :duration, presence: true

  def self.search(params)
    results = Flight.all

    if params[:departure_airport_id].present?
      results = results.where departure_airport_id: params[:departure_airport_id]
    end

    if params[:arrival_airport_id].present?
      results = results.where arrival_airport_id: params[:arrival_airport_id]
    end

    if params[:start_datetime].present?
      results = results.where start_datetime: params[:start_datetime].to_date.all_day
    end

    results
  end
end

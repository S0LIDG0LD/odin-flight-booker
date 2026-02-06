# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Clear out existing data
Flight.destroy_all
Airport.destroy_all

puts "Clearing database..."

# 1. Create Airports
sfo = Airport.create!(code: "SFO", name: "San Francisco")
jfk = Airport.create!(code: "JFK", name: "New York JFK")
lhr = Airport.create!(code: "LHR", name: "London Heathrow")
cdg = Airport.create!(code: "CDG", name: "Paris Charles de Gaulle")
hnd = Airport.create!(code: "HND", name: "Tokyo Haneda")

airports = [ sfo, jfk, lhr, cdg, hnd ]
puts "Created #{Airport.count} airports."

# 2. Create Flights
# We'll generate flights for the next 14 days
puts "Generating flights..."

airports.each do |origin|
  airports.each do |destination|
    next if origin == destination # Can't fly to the same place

    # Create 3 flights for each route at different times/dates
    3.times do |i|
      # Randomize date: between tomorrow and 2 weeks from now
      random_day = rand(1..14).days.from_now

      # Randomize time: between 6 AM and 10 PM
      departure_time = random_day.change(hour: rand(6..22), min: [ 0, 15, 30, 45 ].sample)

      Flight.create!(
        departure_airport: origin,
        arrival_airport: destination,
        start_datetime: departure_time,
        duration: rand(120..720) # 2 to 12 hours
      )
      end
  end
end

puts "Created #{Flight.count} flights."

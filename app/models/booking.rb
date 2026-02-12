class Booking < ApplicationRecord
  belongs_to :flight

  # a booking can have many passengers
  has_many :passengers, dependent: :destroy

  # this is to have the nested passengers form
  accepts_nested_attributes_for :passengers
end

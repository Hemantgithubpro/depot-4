class Address < ApplicationRecord
  has_many :users

  validates :state, :city, :country, :pincode, presence: true
end

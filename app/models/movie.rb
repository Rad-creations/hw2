class Movie < ApplicationRecord
  belongs_to :studio
  has_many :characters
  has_many :actors, through: :characters
end
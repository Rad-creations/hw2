class Actor < ApplicationRecord
  belongs_to :agent, optional: true
  has_many :characters
  has_many :movies, through: :characters
end
class Doctor < ApplicationRecord
  # Iste eksik olan sihirli satir bu:
  has_many :appointments
  
  validates :name, presence: true
  validates :branch, presence: true
end

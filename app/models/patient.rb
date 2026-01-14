class Patient < ApplicationRecord
  belongs_to :doctor
  belongs_to :appointment
  validates :name, presence: true
end
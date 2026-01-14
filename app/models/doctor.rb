class Doctor < ApplicationRecord
 #association-->doc has many appointments with many patients
  has_many :appointments
  has_many :patients, through: :appointments
#validates the input value
  validates :name, presence: true, length: { minimum: 3 }
  validates :doctor_id, presence: true, uniqueness: true
  validates :qualification, presence: true
  validates :specialization, presence: true, inclusion: { 
    in: ['ENT', 'Physio', 'Cardiology', 'Neurology'],
    message: "%{value} is not a valid specialization" 
  }
  

end
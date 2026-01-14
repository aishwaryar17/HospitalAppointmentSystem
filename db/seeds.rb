# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Doctor.create(doctor_id: 101, specialization: "Cardiology", availability: "Mon-Fri")
Doctor.create(doctor_id: 102, specialization: "Neurology", availability: "Tue-Sat")

    20.times do |i|
        puts("Creating doctor #{i}")
  Doctor.create(
    doctor_id: i + 1,
    specialization: "Neurology",
    availability: "10-12pm",
    name: "Doctor #{i + 1}",      
    qualification: "MBBS"
  )
end
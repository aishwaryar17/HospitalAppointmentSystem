class CreatePatients < ActiveRecord::Migration[7.2]
  def change
    create_table :patients do |t|
      t.string :name
      t.integer :appointment_id
      t.integer :doctor_id

      t.timestamps
    end
  end
end

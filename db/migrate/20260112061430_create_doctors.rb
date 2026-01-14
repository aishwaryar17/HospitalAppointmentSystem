class CreateDoctors < ActiveRecord::Migration[7.2]
  def change
    create_table :doctors do |t|
      t.integer :doctor_id
      t.string :specialization
      t.string :availability

      t.timestamps
    end
  end
end

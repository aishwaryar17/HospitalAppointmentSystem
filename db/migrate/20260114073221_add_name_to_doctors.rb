class AddNameToDoctors < ActiveRecord::Migration[7.2]
  def change
    add_column :doctors, :name, :string
  end
end

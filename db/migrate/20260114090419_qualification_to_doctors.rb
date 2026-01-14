class QualificationToDoctors < ActiveRecord::Migration[7.2]
  def change
    add_column :doctors, :qualification, :string
  end
end

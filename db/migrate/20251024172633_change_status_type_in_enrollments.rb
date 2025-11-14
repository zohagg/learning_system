class ChangeStatusToIntegerInEnrollments < ActiveRecord::Migration[7.1]
  def change
    remove_column :enrollments, :status, :string
    add_column :enrollments, :status, :integer, default: 0, null: false
  end
end

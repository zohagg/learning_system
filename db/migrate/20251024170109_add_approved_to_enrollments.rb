class AddApprovedToEnrollments < ActiveRecord::Migration[7.1]
  def change
    add_column :enrollments, :approved, :boolean, default: false
  end
end

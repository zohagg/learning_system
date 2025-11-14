class AddDefaultStatusToEnrollments < ActiveRecord::Migration[8.0]
  def change
    change_column_default :enrollments, :status, 0
  end
end

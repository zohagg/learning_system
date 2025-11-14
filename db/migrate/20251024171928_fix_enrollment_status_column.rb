class FixEnrollmentStatusColumn < ActiveRecord::Migration[7.0]
  def change
    # Remove wrong status column if it exists
    if column_exists?(:enrollments, :status)
      remove_column :enrollments, :status
    end

    # Add correct enum column
    add_column :enrollments, :status, :integer, default: 0, null: false

    # Remove old approved flag
    if column_exists?(:enrollments, :approved)
      remove_column :enrollments, :approved
    end
  end
end

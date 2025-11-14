class AddDueDateToAssignments < ActiveRecord::Migration[8.0]
  def change
    add_column :assignments, :due_date, :datetime
  end
end


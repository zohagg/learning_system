class CreateEnrollments < ActiveRecord::Migration[8.0]
  def change
    create_table :enrollments do |t|
      t.references :student, null: false, foreign_key: { to_table: :users }
      t.references :course, null: false, foreign_key: true
      t.integer :status, default: 0, null: false  # 0 = pending, 1 = approved, 2 = rejected
      t.timestamps
    end
  end
end

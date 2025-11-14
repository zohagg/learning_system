class CreateSubmissions < ActiveRecord::Migration[7.0]
  def change
    create_table :submissions do |t|
      t.references :assignment, null: false, foreign_key: true
      t.references :student, null: false, foreign_key: { to_table: :users }
      t.integer :grade
      t.datetime :submitted_at
      t.datetime :graded_at
      t.references :grader, foreign_key: { to_table: :users } # teacher who graded

      t.timestamps
    end
  end
end

class CreateTeachers < ActiveRecord::Migration[8.1]
  def change
    create_table :teachers do |t|
      t.string :name
      t.string :course
      t.integer :experience
      t.string :email
      t.string :subjects_taught

      t.timestamps
    end
  end
end

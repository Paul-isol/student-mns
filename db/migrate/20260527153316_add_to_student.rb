class AddToStudent < ActiveRecord::Migration[8.1]
  def change
    add_column :students, :class_room, :integer
    add_column :students, :section, :string
    add_column :students, :age, :integer
    add_column :students, :gender, :string
  end
end
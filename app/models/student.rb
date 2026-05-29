class Student < ApplicationRecord
  validates :first_name,
            :last_name,
            :email,
            :age,
            :class_room,
            :section,
            :gender,
            presence: true
end

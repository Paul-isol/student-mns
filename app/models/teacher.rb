class Teacher < ApplicationRecord
    validates :name, :email, :course, :experience, :subjects_taught, presence: true
end

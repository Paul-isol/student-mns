# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Student.destroy_all

first_names = ["Paul", "Isaac", "Sam", "Rachel", "Sonia", "John", "Doe"]
last_names = ["Isol", "Jones", "Brown", "Williams", "Johnson", "Taylor", "Miller"]
genders = ["Male", "Female"]
sections = ["A", "B", "C", "D", "E"]
class_rooms = [10, 11, 12]
emails = ["isolpaul@gmail.com", "isaacjones@gmail.com", "sambrown@gmail.com", "racheldoe@gmail.com", "soniapeter@gmail.com", "johnyoung@gmail.com", "doewhite@gmail.com"]
age = [20, 21, 22, 23, 24, 25, 26]

7.times do |i|
    Student.create(
        first_name: first_names[i],
        last_name: last_names[i],
        email: emails[i],
        age: age[i],
        class_room: class_rooms[i%3],
        gender: genders[i%2],
        section: sections[i%5]
    )
end

puts "Database seeded successfully. Created #{Student.count} students"
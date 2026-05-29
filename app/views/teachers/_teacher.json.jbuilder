json.extract! teacher, :id, :name, :course, :experience, :email, :subjects_taught, :created_at, :updated_at
json.url teacher_url(teacher, format: :json)

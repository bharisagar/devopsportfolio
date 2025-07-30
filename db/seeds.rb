# Create admin user
admin = User.find_or_create_by(email: 'admin@devops.com') do |user|
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.first_name = 'Admin'
  user.last_name = 'User'
  user.mobile_number = '11234567890'
  user.role = 'admin'
end

# Create test student
student = User.find_or_create_by(email: 'sagarbhari06@gmail.com') do |user|
  user.password = 'pass123'
  user.password_confirmation = 'pass123'
  user.first_name = 'Bari'
  user.last_name = 'Sagar'
  user.mobile_number = '8904370081'
  user.role = 'student'
end

puts "Created admin user: #{admin.email}"
puts "Created student user: #{student.email}"
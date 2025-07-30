class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  enum :role, { student: 0, admin: 1 }, default: :student, prefix: true
  
  has_many :assignments, dependent: :destroy
  
  validates :first_name, :last_name, presence: true
  validates :mobile_number, presence: true, 
            format: { with: /\A[\+]?[1-9][\d]{0,15}\z/, message: "Invalid mobile number format" }
  
  def full_name
    "#{first_name} #{last_name}"
  end
  
  def completed_assignments_count
    assignments.completed.count
  end

  def admin?
    role == 'admin'
  end
  
  def student?
    role == 'student'
  end
  
  def assignment_status_summary
    return "No assignments" if assignments.empty?
    
    completed = assignments.completed.count
    in_progress = assignments.in_progress.count
    pending = assignments.pending.count
    
    if completed > 0 && in_progress == 0 && pending == 0
      "Completed"
    elsif in_progress > 0
      "In Progress"
    else
      "Pending"
    end
  end

end
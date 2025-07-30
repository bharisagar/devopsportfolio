class AdminController < ApplicationController
  before_action :ensure_admin
  
  def dashboard
    @students = User.role_student.includes(:assignments).order(:first_name)
    @total_students = @students.count
    @total_assignments = Assignment.count
    @completed_assignments = Assignment.completed.count
  end
  
  def student_assignments
    @student = User.find(params[:id])
    @assignments = @student.assignments.recent
  end
  
  private
  
  def ensure_admin
    redirect_to root_path, alert: "Access denied." unless current_user&.admin?
  end
end
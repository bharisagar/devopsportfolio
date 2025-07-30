# app/controllers/assignments_controller.rb
class AssignmentsController < ApplicationController
  before_action :set_assignment, only: [:show, :edit, :update, :destroy]
  before_action :ensure_student, except: [:show]
  
  def index
    @assignments = current_user.assignments.recent
  end
  
  def show
    unless @assignment.user == current_user || current_user.admin?
      redirect_to assignments_path, alert: "Access denied."
    end
  end
  
  def new
    @assignment = current_user.assignments.build
  end
  
  def create
    @assignment = current_user.assignments.build(assignment_params)
    
    if @assignment.save
      redirect_to assignments_path, notice: "Assignment submitted successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  def edit
    unless @assignment.user == current_user
      redirect_to assignments_path, alert: "Access denied."
    end
  end
  
  def update
    if @assignment.user == current_user && @assignment.update(assignment_params)
      redirect_to assignment_path(@assignment), notice: "Assignment updated successfully!"
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    if @assignment.user == current_user
      @assignment.destroy
      redirect_to assignments_path, notice: "Assignment deleted successfully!"
    else
      redirect_to assignments_path, alert: "Access denied."
    end
  end
  
  private
  
  def set_assignment
    @assignment = Assignment.find(params[:id])
  end
  
  def assignment_params
    params.require(:assignment).permit(:title, :description, :content, :file_url, :link_url, :status, :assignment_file)
  end
  
  def ensure_student
    redirect_to root_path, alert: "Access denied." unless current_user&.student?
  end
end
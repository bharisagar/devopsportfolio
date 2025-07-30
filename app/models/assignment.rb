# app/models/assignment.rb
class Assignment < ApplicationRecord
  enum :status, { pending: 0, in_progress: 1, completed: 2 }, default: :pending

  belongs_to :user
  
  # Add Active Storage for file uploads
  has_one_attached :assignment_file
  
  validates :title, presence: true, length: { minimum: 3, maximum: 200 }
  validates :user_id, presence: true
  
  validate :must_have_content
  validate :file_size_validation
  validate :file_type_validation
  
  scope :recent, -> { order(created_at: :desc) }
  
  private
  
  def must_have_content
    if content.blank? && !assignment_file.attached? && file_url.blank? && link_url.blank?
      errors.add(:base, "Assignment must have either content, file, or link")
    end
  end
  
  def file_size_validation
    if assignment_file.attached?
      if assignment_file.blob.byte_size > 10.megabytes
        errors.add(:assignment_file, "File size must be less than 10MB")
      end
    end
  end
  
  def file_type_validation
    if assignment_file.attached?
      acceptable_types = %w[application/pdf application/msword application/vnd.openxmlformats-officedocument.wordprocessingml.document text/plain image/jpeg image/png]
      unless acceptable_types.include?(assignment_file.blob.content_type)
        errors.add(:assignment_file, "File must be a PDF, DOC, DOCX, TXT, JPG, or PNG")
      end
    end
  end
end
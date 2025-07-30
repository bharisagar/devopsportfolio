module ApplicationHelper
  include AssignmentsHelper

  def flash_class(type)
    case type.to_sym
    when :notice
      "bg-green-100 border border-green-400 text-green-700"
    when :alert
      "bg-red-100 border border-red-400 text-red-700"
    when :error
      "bg-red-100 border border-red-400 text-red-700"
    else
      "bg-blue-100 border border-blue-400 text-blue-700"
    end
  end
  
  def status_badge_class(status)
    case status.to_s.downcase
    when 'completed'
      'bg-green-100 text-green-800'
    when 'in progress', 'in_progress'
      'bg-yellow-100 text-yellow-800'
    when 'pending'
      'bg-gray-100 text-gray-800'
    else
      'bg-gray-100 text-gray-800'
    end
  end
  
  def assignment_border_color(status)
    case status.to_s
    when 'completed'
      'border-green-400'
    when 'in_progress'
      'border-yellow-400'
    when 'pending'
      'border-gray-400'
    else
      'border-gray-400'
    end
  end
end
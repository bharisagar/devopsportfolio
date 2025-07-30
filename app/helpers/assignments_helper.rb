module AssignmentsHelper
  def assignment_border_color(status)
    case status.to_s
    when 'pending'
      'border-yellow-400'
    when 'in_progress'
      'border-blue-400'
    when 'completed'
      'border-green-400'
    else
      'border-gray-400'
    end
  end

  def assignment_status_color(status)
    case status.to_s
    when 'pending'
      'bg-yellow-100 text-yellow-800'
    when 'in_progress'
      'bg-blue-100 text-blue-800'
    when 'completed'
      'bg-green-100 text-green-800'
    else
      'bg-gray-100 text-gray-800'
    end
  end
end
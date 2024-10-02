module ApplicationHelper

  def flash_class(level)
    case level
    when 'success', 'notice'
      'flash-success'
    else
      'flash-error'
    end
  end
end

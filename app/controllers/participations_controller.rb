class ParticipationsController < ApplicationController
  def participate
    case @current_user.age
    when 0..12
      message = "Kids' Zone - Parental consent required"
    when 13..17
      message = "Teen Zone - Limited Access"
    else
      message = "Adult Zone - Full Access"
    end
    render json: { participation: message }
  end
end
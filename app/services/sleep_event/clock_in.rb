class SleepEvent::ClockIn
  attr_reader :user, :errors

  def initialize(user)
    @user = user
    @errors = []
  end

  def call(params: {})
    if params[:slept_at].present?
      sleeping_event = user.sleep_events.create!(params)
    elsif params[:woke_at].present?
      if sleeping_event = user.sleep_events.most_recent_sleeping_event
        sleeping_event.update!(params)
      else
        errors << "No sleeping event found"
      end
    else
      errors << "Invalid params"
    end

    errors.empty? ? sleeping_event : false
  end
end

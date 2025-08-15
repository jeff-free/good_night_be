class User::SleepEventsController < User::BaseController
  def index
    render json: { sleep_events: Current.user.sleep_events.order(:created_at) }
  end
end

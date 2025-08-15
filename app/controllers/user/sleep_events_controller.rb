class User::SleepEventsController < User::BaseController
  def index
    render json: { sleep_events: Current.user.sleep_events.order(:created_at) }
  end

  def create
    clock_in = SleepEvent::ClockIn.new(Current.user)
    if clock_in.call(params: sleep_event_params)
      render json: { sleep_events: Current.user.sleep_events.order(created_at: :desc) }
    else
      render json: { errors: clock_in.errors }, status: :unprocessable_entity
    end
  end

  private

  def sleep_event_params
    params.require(:sleep_event).permit(:slept_at, :woke_at)
  end
end

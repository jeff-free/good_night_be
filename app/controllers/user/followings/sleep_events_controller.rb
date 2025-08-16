class User::Followings::SleepEventsController < User::BaseController
  def index
    sleep_events =
      SleepEvent.sort_by_duration.includes(:user).where(user_id: Current.user.following_users.pluck(:id)).in_last_week

    render json: { sleep_events: sleep_events.as_json(include: { user: { only: %i[id name] } }) }
  end
end

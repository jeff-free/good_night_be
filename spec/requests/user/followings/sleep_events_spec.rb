require "rails_helper"
require "requests/shared_examples/authentication"

RSpec.describe "/user/followings/sleep_events", type: :request do
  include ActiveSupport::Testing::TimeHelpers

  describe "GET /user/followings/sleep_events" do
    it_behaves_like "unauthenticated", { http_method: :get, url: "/user/followings/sleep_events" }

    it "returns sleep events of following users" do
      travel_to Time.current
      user = create(:user)
      followee1 = create(:user)
      followee2 = create(:user)
      longest_sleep_event =
        create(:sleep_event, user: followee1, slept_at: Time.current, woke_at: Time.current + 3.hours)
      second_longest_sleep_event =
        create(:sleep_event, user: followee2, slept_at: Time.current, woke_at: Time.current + 2.hours)
      shortest_sleep_event =
        create(:sleep_event, user: followee1, slept_at: Time.current, woke_at: Time.current + 1.hours)
      create(:user_following, follower: user, followee: followee1)
      create(:user_following, follower: user, followee: followee2)
      get "/user/followings/sleep_events", headers: user_auth_headers(user)
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["sleep_events"]).to eq(
        [longest_sleep_event.as_json.merge(user: { id: followee1.id, name: followee1.name }).as_json,
         second_longest_sleep_event.as_json.merge(user: { id: followee2.id, name: followee2.name }).as_json,
         shortest_sleep_event.as_json.merge(user: { id: followee1.id, name: followee1.name }).as_json]
      )
    end
  end
end

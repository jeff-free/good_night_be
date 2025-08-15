require "rails_helper"
require "requests/shared_examples/authentication"

RSpec.describe "User::SleepEvents", type: :request do
  include ActiveSupport::Testing::TimeHelpers

  describe "GET /user/sleep_events" do
    it_behaves_like "unauthenticated", { http_method: :get, url: "/user/sleep_events" }

    it "returns sleep events of user" do
      user = create(:user)
      first_sleep_event, second_sleep_event, third_sleep_event = create_list(:sleep_event, 3, user: user)
      get "/user/sleep_events", headers: { "Authorization" => "Bearer #{user_auth_jwt(user)}" }
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["sleep_events"]).to eq(
        [first_sleep_event, second_sleep_event, third_sleep_event].map(&:as_json)
      )
    end
  end

  describe "POST /user/sleep_events" do
    it_behaves_like "unauthenticated", { http_method: :post, url: "/user/sleep_events" }

    it "creates a new sleep event" do
      travel_to(Time.current)
      user = create(:user)
      expect {
        post "/user/sleep_events",
          headers: { "Authorization" => "Bearer #{user_auth_jwt(user)}" },
          params: { sleep_event: { slept_at: Time.current, woke_at: Time.current + 1.hour } }
      }.to change(user.sleep_events, :count).by(1)
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["sleep_events"]).to eq(
        [user.sleep_events.order(created_at: :desc).first.as_json]
      )
    end
  end
end

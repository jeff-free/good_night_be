require "rails_helper"
require "requests/shared_examples/authentication"

RSpec.describe "User::FollowingsController", type: :request do
  describe "POST /user/followings" do
    it_behaves_like "unauthenticated", { http_method: :post, url: "/user/followings" }

    it "creates a new following" do
      user = create(:user)
      followee = create(:user)
      expect {
        post "/user/followings", headers: user_auth_headers(user), params: { followee_id: followee.id }
      }.to change(user.followings, :count).by(1)
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["following_user_id"]).to eq(followee.id)
    end
  end

  describe "DELETE /user/followings/:id" do
    it_behaves_like "unauthenticated", { http_method: :delete, url: "/user/followings/1" }

    it "deletes a following" do
      user = create(:user)
      followee = create(:user)
      following = create(:user_following, follower: user, followee: followee)
      expect { delete "/user/followings/#{following.id}", headers: user_auth_headers(user) }.
        to change(user.followings, :count).by(-1).
        and change { User::Following.exists?(id: following.id) }.to(false)
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)["following_user_id"]).to eq(followee.id)
    end
  end
end

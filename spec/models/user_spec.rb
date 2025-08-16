require "rails_helper"

RSpec.describe User, type: :model do
  describe "associations" do
    it { is_expected.to have_many(:followings).class_name("User::Following").with_foreign_key(:follower_id) }
    it { is_expected.to have_many(:following_users).class_name("User").through(:followings).source(:followee) }
  end

  describe "callbacks" do
    describe "before_create" do
      describe "generate_auth_token" do
        it "generates an auth_token" do
          user = create(:user, email_address: "test@example.com", password: "password", auth_token: nil)
          expect(user.auth_token).to be_present
        end
      end
    end
  end

  describe "#generate_auth_token" do
    it "generates an auth_token" do
      allow(SecureRandom).to receive(:hex).with(16).and_return("1234567890")
      expect(described_class.new.generate_auth_token).to eq("1234567890")
    end
  end
end

class User < ApplicationRecord
  has_secure_password

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  before_create :generate_auth_token

  has_many :sleep_events, dependent: :delete_all
  has_many :followings, class_name: "User::Following", foreign_key: :follower_id
  has_many :following_users, class_name: "User", through: :followings, source: :followee

  def generate_auth_token
    self.auth_token = SecureRandom.hex(16)
  end
end

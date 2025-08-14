class User < ApplicationRecord
  has_secure_password

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  before_create :generate_auth_token

  def generate_auth_token
    self.auth_token = SecureRandom.hex(16)
  end
end

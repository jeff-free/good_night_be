FactoryBot.define do
  factory :user do
    email_address { "test@example.com" }
    password { SecureRandom.hex(16) }
  end
end

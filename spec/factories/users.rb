FactoryBot.define do
  factory :user do
    email_address { "#{SecureRandom.hex(16)}@example.com" }
    password { SecureRandom.hex(16) }
  end
end

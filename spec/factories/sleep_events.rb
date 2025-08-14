FactoryBot.define do
  factory :sleep_event do
    user
    slept_at { Time.current }
    woke_at { Time.current + 1.hour }
  end
end

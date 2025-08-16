FactoryBot.define do
  factory :user_following, class: 'User::Following' do
    follower { nil }
    followee { nil }
  end
end

class SleepEvent < ApplicationRecord
  belongs_to :user

  validates :slept_at, presence: true
  validates :woke_at, comparison: { greater_than: :slept_at }
end

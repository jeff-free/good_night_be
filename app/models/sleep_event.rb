class SleepEvent < ApplicationRecord
  belongs_to :user

  validates :slept_at, presence: true
  validates :woke_at, comparison: { greater_than: :slept_at }, allow_nil: true

  def self.most_recent_sleeping_event
    where.not(slept_at: nil).where(woke_at: nil).order(created_at: :desc).first
  end
end

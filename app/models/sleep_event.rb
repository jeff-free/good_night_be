class SleepEvent < ApplicationRecord
  belongs_to :user

  validates :slept_at, presence: true
  validates :woke_at, comparison: { greater_than: :slept_at }, allow_nil: true

  scope :in_last_week, -> { where(created_at: 1.week.ago..Time.current) }
  scope :sort_by_duration, -> {
    where.not(slept_at: nil).where.not(woke_at: nil).order(Arel.sql("(woke_at - slept_at) DESC"))
  }

  def self.most_recent_sleeping_event
    where.not(slept_at: nil).where(woke_at: nil).order(created_at: :desc).first
  end
end

require 'rails_helper'

RSpec.describe SleepEvent, type: :model do
  describe "validations" do
    it { is_expected.to validate_presence_of(:slept_at) }

    context "woke_at comparison" do
      subject { build(:sleep_event, slept_at: Time.current, woke_at: Time.current - 1.hour) }

      it { is_expected.to validate_comparison_of(:woke_at).is_greater_than(:slept_at) }
    end
  end

  describe ".in_last_week" do
    it "returns sleep events created in the last week" do
      sleep_event = create(:sleep_event, created_at: 1.week.ago + 1.minute)
      sleep_event_out_of_last_week = create(:sleep_event, created_at: 1.week.ago - 1.minute)
      expect(described_class.in_last_week).to eq([sleep_event])
      expect(described_class.in_last_week).not_to include(sleep_event_out_of_last_week)
    end
  end

  describe ".sort_by_duration" do
    it "sorts sleep events by duration" do
      sleep_event1 = create(:sleep_event, slept_at: Time.current, woke_at: Time.current + 1.hour)
      sleep_event2 = create(:sleep_event, slept_at: Time.current, woke_at: Time.current + 2.hours)
      sleep_event3 = create(:sleep_event, slept_at: Time.current, woke_at: Time.current + 3.hours)
      expect(described_class.sort_by_duration).to eq([sleep_event3, sleep_event2, sleep_event1])
    end

    it "ignores sleep events with nil slept_at or woke_at" do
      included_sleep_event = create(:sleep_event, slept_at: Time.current, woke_at: Time.current + 1.hour)
      excluded_sleep_event = create(:sleep_event, slept_at: Time.current, woke_at: nil)
      expect(described_class.sort_by_duration).to eq([included_sleep_event])
      expect(described_class.sort_by_duration).not_to include(excluded_sleep_event)
    end
  end
end

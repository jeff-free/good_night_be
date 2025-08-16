require 'rails_helper'

RSpec.describe SleepEvent, type: :model do
  describe "validations" do
    it { is_expected.to validate_presence_of(:slept_at) }

    context "woke_at comparison" do
      subject { build(:sleep_event, slept_at: Time.current, woke_at: Time.current - 1.hour) }

      it { is_expected.to validate_comparison_of(:woke_at).is_greater_than(:slept_at) }
    end
  end

  describe ".sort_by_duration" do
    it "sorts sleep events by duration" do
      sleep_event1 = create(:sleep_event, slept_at: Time.current, woke_at: Time.current + 1.hour)
      sleep_event2 = create(:sleep_event, slept_at: Time.current, woke_at: Time.current + 2.hours)
      sleep_event3 = create(:sleep_event, slept_at: Time.current, woke_at: Time.current + 3.hours)
      expect(SleepEvent.sort_by_duration).to eq([sleep_event3, sleep_event2, sleep_event1])
    end

    it "ignores sleep events with nil slept_at or woke_at" do
      included_sleep_event = create(:sleep_event, slept_at: Time.current, woke_at: Time.current + 1.hour)
      excluded_sleep_event = create(:sleep_event, slept_at: Time.current, woke_at: nil)
      expect(SleepEvent.sort_by_duration).to eq([included_sleep_event])
      expect(SleepEvent.sort_by_duration).not_to include(excluded_sleep_event)
    end
  end
end

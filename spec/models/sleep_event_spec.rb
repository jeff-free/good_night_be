require 'rails_helper'

RSpec.describe SleepEvent, type: :model do
  describe "validations" do
    it { is_expected.to validate_presence_of(:slept_at) }

    context "woke_at comparison" do
      subject { build(:sleep_event, slept_at: Time.current, woke_at: Time.current - 1.hour) }

      it { is_expected.to validate_comparison_of(:woke_at).is_greater_than(:slept_at) }
    end
  end
end

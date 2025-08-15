require "rails_helper"

RSpec.describe SleepEvent::ClockIn do
  describe "#call" do
    context "when params[:slept_at] is present" do
      it "creates a new sleep event" do
        current_time = Time.current
        user = create(:user)
        expect { described_class.new(user).call(params: { slept_at: current_time, woke_at: current_time + 1.hour }) }.
          to change(user.sleep_events, :count).by(1)
        expect(user.sleep_events.last.slept_at).to eq(current_time)
        expect(user.sleep_events.last.woke_at).to eq(current_time + 1.hour)
      end
    end

    context "when params[:slept_at] is not present" do
      context "when sleep_events is present" do
        it "updates the most recent sleep event" do
          current_time = Time.current
          user = create(:user)
          sleeping_event = create(:sleep_event, user: user, slept_at: current_time - 1.hour, woke_at: nil)
          expect { described_class.new(user).call(params: { woke_at: current_time }) }.
            to change { sleeping_event.reload.woke_at }.to(current_time)
        end
      end

      context "when sleep_events is not present" do
        it "returns false" do
          user = create(:user)
          clock_in = described_class.new(user)
          expect(clock_in.call(params: { slept_at: nil, woke_at: Time.current })).to be(false)
          expect(clock_in.errors).to eq(["No sleeping event found"])
        end
      end
    end

    context "when params[:slept_at] and params[:woke_at] are not present" do
      it "returns false" do
        user = create(:user)
        clock_in = described_class.new(user)
        expect(clock_in.call(params: { slept_at: nil, woke_at: nil })).to be(false)
        expect(clock_in.errors).to eq(["Invalid params"])
      end
    end
  end
end

class AddCompositeIndexForSleepingDuration < ActiveRecord::Migration[8.1]
  def up
    connection.execute <<-SQL
      CREATE INDEX idx_user_sleep_duration ON sleep_events (user_id, (woke_at - slept_at))
      WHERE slept_at IS NOT NULL AND woke_at IS NOT NULL
    SQL
  end

  def down
    connection.execute <<-SQL
      DROP INDEX idx_user_sleep_duration
    SQL
  end
end

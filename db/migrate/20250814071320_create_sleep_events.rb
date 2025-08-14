class CreateSleepEvents < ActiveRecord::Migration[8.1]
  def up
    create_table :sleep_events do |t|
      t.references :user, null: false, foreign_key: true
      t.datetime :slept_at
      t.datetime :woke_at

      t.timestamps
    end

    add_index :sleep_events, :created_at
    connection.execute <<-SQL
      CREATE INDEX idx_sleep_duration ON sleep_events ((woke_at - slept_at))
      WHERE slept_at IS NOT NULL AND woke_at IS NOT NULL
    SQL
  end

  def down
    drop_table :sleep_events
  end
end

class AddUrlToHitCounters < ActiveRecord::Migration[8.1]
  def change
    add_column :hit_counters, :url, :string, null: false
    add_index :hit_counters, :url, unique: true
  end
end

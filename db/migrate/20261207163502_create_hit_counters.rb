class CreateHitCounters < ActiveRecord::Migration[8.1]
  def change
    create_table :hit_counters do |t|
      t.integer :hits, null: false, default: 0
      t.timestamps
    end
  end
end

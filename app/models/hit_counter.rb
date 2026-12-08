class HitCounter < ApplicationRecord
  def self.register_hit
    hit_counter = first_or_create!
    hit_counter.increment!(:hits)
    hit_counter.hits
  end

  def self.current_hits
    first&.hits || 0
  end
end

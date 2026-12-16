class HitCounter < ApplicationRecord
  validates :url, presence: true, uniqueness: true

  def self.register_hit(url)
    hit_counter = find_or_create_by!(url: url)
    hit_counter.increment!(:hits)
    hit_counter.hits
  end

  def self.current_hits(url)
    find_by(url: url)&.hits || 0
  end
end

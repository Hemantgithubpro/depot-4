class Rating < ApplicationRecord
  belongs_to :user
  belongs_to :product

  validates :user_id, uniqueness: { scope: :product_id }
  validates :rating, presence: true, inclusion: { in: 0..5 }
  validate :rating_in_steps

  private

  def rating_in_steps
    return if rating.blank?

    errors.add(:rating, "must be multiple of 0.5") unless (rating % 0.5).zero?
  end
end

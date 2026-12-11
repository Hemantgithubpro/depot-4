class Product < ApplicationRecord
  MAX_IMAGES = 3

  has_many :line_items, dependent: :restrict_with_error
  has_many :carts, through: :line_items
  has_many :ratings, dependent: :destroy
  belongs_to :category, counter_cache: true
  scope :enabled, -> { where(enabled: true) }
  has_many_attached :images

  validates :title, :description, :images, presence: true
  validates :title, uniqueness: true
  validate :acceptable_image
  validates :title, length: { minimum: 10 }
  validates :price, numericality: { greater_than_or_equal_to: 0.01 }, if: -> { price.present? }
  validates :enabled, inclusion: { in: [ true, false ] }
  validates :discount_price, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: ->(product) { product.price } }, allow_blank: true
  validates :permalink, uniqueness: true, format: { with: /\A[a-zA-Z0-9]+(?:-[a-zA-Z0-9]+){2,}\z/ }
  validates :image_url, url: true, allow_blank: true
  validate :ensure_description_between_5_10_words
  validates :category, presence: { message: "must be selected" }

  before_validation :set_default_title
  after_validation :set_default_discount_price

  def self.atleast_one_line_item
    joins(:line_items).distinct
  end

  def self.titles_with_line_item
    atleast_one_line_item.pluck(:title)
  end

  def average_rating
    return if ratings.empty?

    ratings.sum(&:rating).to_f / ratings.size
  end

  private

    def acceptable_image
      return unless images.attached?

      acceptable_types = [ "image/gif", "image/jpeg", "image/png" ]

      if images.any? { |image| acceptable_types.exclude?(image.content_type) }
        errors.add(:images, "must be a GIF, JPG or PNG image")
      end

      if images.size > MAX_IMAGES
        errors.add(:images, "at most #{MAX_IMAGES} images allowed")
      end
    end

    def set_default_title
      self.title = "abc" if title.blank?
    end

    def set_default_discount_price
      self.discount_price = price if discount_price.blank? && price.present?
    end

    def ensure_description_between_5_10_words
      return if description.nil?

      word_count = description.split.size
      unless word_count.between?(5, 10)
        errors.add(:description, "must have 5 to 10 words")
      end
    end
end

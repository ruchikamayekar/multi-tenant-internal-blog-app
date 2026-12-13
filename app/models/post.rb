class Post < ApplicationRecord
  belongs_to :user
  belongs_to :tenant

  has_many :comments, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true
  validates :slug, presence: true, uniqueness: true

  before_validation :generate_slug, if: -> {
    slug.blank? && title.present?
  }

  scope :published, -> {
    where(published: true)
  }

  scope :recent, -> {
    order(created_at: :desc)
  }

  def to_param
    slug
  end

  def published?
    published_at.present? && published_at <= Time.current
  end

  private

  def generate_slug
    self.slug = title.parameterize
  end
end
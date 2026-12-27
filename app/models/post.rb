class Post < ApplicationRecord
  belongs_to :user
  belongs_to :tenant

  has_many :comments, dependent: :destroy

  validates :title, presence: true
  validates :body, presence: true
  validates :slug, presence: true, uniqueness: true

  # attr_accessor :publish

  before_validation :generate_slug, if: -> {
    slug.blank? && title.present?
  }

  before_validation :set_published_at, if: -> { publish == "1" }

  before_validation :set_tenant_id, if: -> { tenant_id.blank? }

  scope :published, -> {
    where(published_at: ..Time.current)
  }

  scope :recent, -> {
    order(created_at: :desc)
  }

  def set_published_at
    self.published_at ||= Time.current
  end

  def set_tenant_id
    self.tenant_id ||= user.tenant_id
  end

  def to_param
    slug
  end

  def published?
    published_at.present? && published_at <= Time.current
  end

  def publish
    published?
  end
  
  def publish=(value)
    if ActiveModel::Type::Boolean.new.cast(value)
      self.published_at ||= Time.current
    else
      self.published_at = nil
    end
  end

  private

  def generate_slug
    self.slug = title.parameterize
  end
end
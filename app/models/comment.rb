class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :user
  belongs_to :tenant

  validates :body, presence: true

  scope :recent, -> {
    order(created_at: :desc)
  }
end

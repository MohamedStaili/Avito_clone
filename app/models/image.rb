class Image < ApplicationRecord
  belongs_to :annonce
  validates :url, presence: true
  validates :annonce, presence: true
  has_one_attached :file
end

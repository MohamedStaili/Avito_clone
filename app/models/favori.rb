class Favori < ApplicationRecord
  belongs_to :user
  belongs_to :annonce
  validates :user, presence: true
  validates :annonce, presence: true
end

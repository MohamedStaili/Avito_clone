class Annonce < ApplicationRecord
  belongs_to :user
  belongs_to :categorie
  belongs_to :ville
  validates :user, presence: true
  validates :categorie, presence: true
  validates :ville, presence: true
  validates :titre, presence: true
  validates :description, presence: true
  validates :etat, presence: true
  validates :prix, presence: true, numericality: { greater_than_or_equal_to: 0 }
  has_one_attached :image
  has_many :commentaires
  has_many :messages
end

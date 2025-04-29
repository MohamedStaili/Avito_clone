class Categorie < ApplicationRecord
  #belongs_to :categorie
  validates :nom, presence: true
  #validates :categorie, presence: true
end

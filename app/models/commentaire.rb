class Commentaire < ApplicationRecord
  belongs_to :user
  belongs_to :annonce
  validates :contenu, presence: true
  validates :user, presence: true
  validates :annonce, presence: true

  include Notificable
  def user_ids
    [ annonce.user_id ]
  end
end

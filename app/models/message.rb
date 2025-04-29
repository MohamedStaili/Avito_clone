class Message < ApplicationRecord
  belongs_to :expediteur
  belongs_to :destinateur
  belongs_to :annonce
  validates :contenu, presence: true
  validates :date_envoi, presence: true
  validates :expediteur, presence: true
  validates :destinateur, presence: true
  validates :annonce, presence: true
  include Notificable
  def user_id
    [ annonce.user_id ]
  end
end

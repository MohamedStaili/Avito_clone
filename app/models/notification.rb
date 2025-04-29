class Notification < ApplicationRecord
  belongs_to :item, polymorphic: true
  belongs_to :user
  after_create { NotificationBroadcastJob.perform_later(self) } # Exécute un Job après création
  scope :latest, -> { order("created_at DESC") }
  scope :unviewed, -> { where(viewed: false) }

  # Retourne le nombre de notifications non lues pour un utilisateur
  def self.for_user(user_id)
    Notification.where(user_id: user_id).unviewed.count
  end
end

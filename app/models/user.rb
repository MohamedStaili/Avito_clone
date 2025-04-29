class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  validates :nom, presence: true
  validates :email, presence: true
  validates :password_digest, presence: true
  validates :telephone, presence: true
  validates :type_user, presence: true
  has_one_attached :image
  has_many :commentaires
  has_many :messages
  has_many :notifications
  def unviewed_notifications_count
    self.notifications.unviewed.count
  end
  before_create :generate_password_reset_toke
  def generate_password_reset_token
    self.password_reset_token = SecureRandom.urlsafe_base64
  end
  def unviewed_notifications_count
    Notification.for_user(self.id)
  end
end

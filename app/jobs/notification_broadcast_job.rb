class NotificationBroadcastJob < ApplicationJob
  queue_as :default

  def perform(notification)
    Rails.logger.info "=== NotificationBroadcastJob exécuté pour la notification ##{notification.id} ==="
  Rails.logger.info "=== Utilisateur cible: #{notification.user_id} ==="

  notification_count = Notification.for_user(notification.user_id)
  Rails.logger.info "=== Nombre de notifications: #{notification_count} ==="

  ActionCable.server.broadcast "notifications.#{notification.user_id}", { action: "new_notification", message: notification_count }
  Rails.logger.info "=== Broadcast envoyé au canal notifications.#{notification.user_id} ==="
  end
end

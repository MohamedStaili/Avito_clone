class NotificationSenderJob < ApplicationJob
  queue_as :default

  def perform(notifiable)
    Array(notifiable.user_id).each do |user_id|
      count = User.find(user_id).unviewed_notifications_count
      ActionCable.server.broadcast("notifications.#{user_id}", {
        action: "new_notification",
        message: count,
        body: "Vous avez une nouvelle notification concernant #{notifiable.class.name}."
      })
    end
  end
end

class NotificationsController < ApplicationController
  def index
    @notifications = Notification.where(user: current_user).unviewed.latest

    respond_to do |format|
      format.html
      format.js
    end
  end

  def update
    @notification = Notification.find(params[:id])

    message = @notification.update(notification_params) ? "Viewed notification" : "There was an error"

    redirect_back fallback_location: root_path, notice: message
  end

  private
  def notification_params
    params.require(:notification).permit(:viewed)
  end
end

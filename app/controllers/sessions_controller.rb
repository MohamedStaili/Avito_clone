# app/controllers/sessions_controller.rb

class SessionsController < ApplicationController
  include Authentication
  allow_unauthenticated_access only: %i[ new create ]
  # la ligne est se proteger contre les attaques DOS :
  # doner seulemnt 10 tentatives chaque 3 minutes
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { redirect_to new_session_url, alert: "Try again later." }

  def new
  end

  def create
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      start_new_session_for(user)
      cookies.signed[:session_token] = {
      value: session.token,
      expires: 30.minutes.from_now,
      httponly: true
    }
      cookies.signed["user.id"] = user.id
      cookies.signed["user.expires_at"] = 30.minutes.from_now
      redirect_to after_authentication_url
    else
      redirect_to new_session_url, alert: "Try another email address or password."
    end
  end

  def destroy
    terminate_session
    cookies.delete("user.id")
    cookies.delete("user.expires_at")

    redirect_to new_session_url
  end
end

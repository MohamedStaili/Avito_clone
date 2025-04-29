# app/mailers/passwords_mailer.rb

class PasswordsMailer < ApplicationMailer
  def reset(user)
    @user = user
    mail subject: "Reset your password", to: user.email
  end
end

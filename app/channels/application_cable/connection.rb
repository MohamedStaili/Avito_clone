# app/channels/application_cable/connection.rb
module ApplicationCable
  class Connection < ActionCable::Connection::Base
    identified_by :current_user

    def connect
      puts "🧩 Tentative de connexion WebSocket avec cookies : #{cookies.to_hash.inspect}"
      self.current_user = find_verified_user
      puts "✅ WebSocket connecté : utilisateur #{current_user.email}"
    end

    private

    def find_verified_user
      session = find_session_by_cookie
      if session && session.user
        session.user
      else
        puts "❌ Échec de l’authentification WebSocket"
        reject_unauthorized_connection
      end
    end

    def find_session_by_cookie
      token = cookies.signed[:session_token]
      puts "🔑 Token signé extrait du cookie : #{token.inspect}"
      Session.find_by(token: token)
    end
  end
end

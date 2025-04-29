#  app/controllers/concerns/authentication.rb

module Authentication
  extend ActiveSupport::Concern

  included do # include est utiliser lorsque on fait appeler cette module ces actions vont etre
    # execute automatiquement comme un callabck
    before_action :require_authentication
    helper_method :authenticated?
  end
  # class methods est utilises pour que lorsque on fait include le module on peut
  # utiliser les methods a l'interieur sans creer une instance de cette module
  class_methods do
    # cette methode est pour permet les user non authentifies d'accder a quelques pages
    def allow_unauthenticated_access(**options)
      skip_before_action :require_authentication, **options
      before_action :resume_session, **options
    end
  end

  private
    def authenticated?
      Current.session.present?
    end
    # pour des liens qui besoin d'etre a'authenfier tu force a authentifier
    def require_authentication
      resume_session || request_authentication
    end

    # recuperer la session s'il existe dans les cookies
    def resume_session
      if session = find_session_by_cookie
        set_current_session session
      end
    end

    def find_session_by_cookie
      if token = cookies.signed[:session_token]
        Session.find_by(token: token)
      end
    end

    # lorsque vous voulez accedez a une page et voys qvez authentifie donc on
    # enrigistre la page voulu pour que tu le reviens apres etre authentifie
    def request_authentication
      if request.get?
        session[:return_to_after_authenticating] = request.fullpath
      else
        session[:return_to_after_authenticating] = request.referer || root_path

      end
      redirect_to new_session_url
    end

    def after_authentication_url
      session.delete(:return_to_after_authenticating) || root_url
    end


    def start_new_session_for(user)
      user.sessions.create!(user_agent: request.user_agent, ip_address: request.remote_ip).tap do |session|
        set_current_session session
      end
    end
    # recupere la session de la cookies et la stocke dans la base
    def set_current_session(session)
      Current.session = session
      cookies.signed.permanent[:session_token] = { value: session.token, httponly: true, same_site: :lax }
    end

    def terminate_session
      Current.session.destroy
      cookies.delete(:session_token)
    end
end

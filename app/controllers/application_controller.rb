class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  include Authentication


  before_action :load_categories
  before_action :load_villes


  def load_categories
    @categorie = Categorie.all
  end
  def load_villes
    @ville = Ville.all
  end
end

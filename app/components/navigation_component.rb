# frozen_string_literal: true

class NavigationComponent < ViewComponent::Base
  def initialize(categorie:, is_authenticated:, user:)
    @categorie = categorie
    @is_authenticated = is_authenticated
    @user = user
  end
end

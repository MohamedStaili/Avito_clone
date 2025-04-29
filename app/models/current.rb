# app/models/current.rb
# current  sert uniquement à stocker des données en mémoire temporairement pendant une requête.
class Current < ActiveSupport::CurrentAttributes
  attribute :session
  delegate :user, to: :session, allow_nil: true
end

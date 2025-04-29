# frozen_string_literal: true

class SuccessModalComponent < ViewComponent::Base
  def initialize(message:)
    @message = message
  end

  def render?
    @message.present?
  end
end

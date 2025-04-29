# app/components/notice_modal_component.rb
# frozen_string_literal: true

class NoticeModalComponent < ViewComponent::Base
  def initialize(data:)
    @data = data
  end

  def render?
    @data.respond_to?(:errors) && @data.errors.any?
  end
end

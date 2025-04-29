class MessagesController < ApplicationController
    def show
      @message = Message.find()
    end
end

class UsersController < ApplicationController
  include Authentication
  allow_unauthenticated_access only: %i[ new create ]
  def new
    @user = User.new
  end
  def show
    @user = User.find(params[:id])
    id_user = params[:id]
    @annonces = Annonce.where(user_id: id_user)
  end
  def create
    @user = User.new(user_params)
    @user.type_user="client"

    if @user.save
      redirect_to new_session_path, notice: "Compte créé avec succès"

    else
      render :new, status: :unprocessable_entity
    end
  end
  def edit
    @user = User.find(params[:id])
  end
  def update
    @user = User.find(params[:id])


    user_params_filtered = user_params.dup


    if user_params_filtered[:password].blank?
      user_params_filtered.delete(:password)
      user_params_filtered.delete(:password_confirmation)
    end

    if user_params_filtered[:image].blank?
      user_params_filtered.delete(:image)
    end


    if @user.update(user_params_filtered)
      redirect_to @user, notice: "Profil mis à jour avec succès."
    else
      render :edit
    end
  end

  private
    def user_params
      params.require(:user).permit(
        :nom, :email, :password, :password_confirmation, :telephone, :image
      )
    end
end

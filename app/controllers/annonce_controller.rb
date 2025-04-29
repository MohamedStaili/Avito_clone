class AnnonceController < ApplicationController
  include Authentication
  allow_unauthenticated_access only: %i[ index show ]
  before_action :load_user

  def load_user
    if Current.session.present?
      user_id = Current.session.user_id
      @user = User.find(user_id)
    else
      @user = nil
    end
  end
  def index
    @annonce = Annonce.all
  end

  def new
    @annonce = Annonce.new
  end
  def show
    @annonce =Annonce.find(params[:id])
    @query = params[:id]
    @commentaire = Commentaire.where(annonce_id: @query)
  end

  def search
    @query = params[:query]
    @annonce = Annonce.where("titre LIKE ? or description LIKE ?", "%#{@query}%", "%#{@query}%")
    render :index
  end
  def categorySearch
    @query = params[:query]
    Rails.logger.debug("Query: #{@query}")
    id_category = Categorie.where(nom: @query).pluck(:id)
    @annonce = Annonce.where(categorie_id: id_category)
    Rails.logger.debug("Annonces: #{@annonce.inspect}")
    render :index
  end

  def edit
    @categorie = Categorie.all
    @annonce = Annonce.find(params[:id])
  end


  def create
    @annonce = Annonce.new(annonce_params)
    user_id = Current.session.user_id
    @annonce.user_id = user_id

    if @annonce.save
      flash[:notice] = "Annonce créée avec succès !"
      redirect_to @annonce
    else
      flash.now[:alert] = "Erreur lors de la création de l'annonce."
      render :new
    end
  end
  def update
    @annonce = Annonce.find(params[:id])
    filtred_annonce = annonce_params.dup

    if filtred_annonce[:titre].blank?
      filtred_annonce.delete([ :titre ])
    end
    if filtred_annonce[:description].blank?
      filtred_annonce.delete([ :description ])
    end
    if filtred_annonce[:etat].blank?
      filtred_annonce.delete([ :etat ])
    end
    if filtred_annonce[:prix].blank?
      filtred_annonce.delete([ :prix ])
    end
    if filtred_annonce[:categorie_id].blank?
      filtred_annonce.delete([ :categorie_id ])
    end
    if filtred_annonce[:image].blank?
      filtred_annonce.delete([ :image ])
    end

    if @annonce.update(filtred_annonce)
      redirect_to @annonce, notice: "Annonce Moidifie avec succés"
    else
      render :edit
    end
  end
  def destroy
    @annonce = Annonce.find(params[:id])
    if @annonce.destroy()
      flash[:notice] = "Annonce supprimes avec succès !"
      redirect_to user_path(Current.session.user_id)
    else
      render :edit, status: :unprocessable_entity
    end
  end
  private
    def annonce_params
      params.require(:annonce).permit(
        :user_id, :titre, :description, :prix, :etat, :categorie_id, :ville_id, :image
      )
    end
end

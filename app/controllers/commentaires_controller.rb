class CommentairesController < ApplicationController
  def show
    @commentaire = Commentaire.find(params[:id])
  end

  def new
    @commentaire = Commentaire.new
  end

  def create
    Rails.logger.info "[CREATE COMMENTAIRE] Paramètres reçus: #{params.inspect}"


    @commentaire = Commentaire.new(commentaire_params)
    @commentaire.user_id = Current.session.user_id
    @commentaire.annonce_id = params[:annonce_id]
    @commentaire.note = 0


    Rails.logger.info "[CREATE COMMENTAIRE] Objet commentaire: #{@commentaire.inspect}"

    if @commentaire.save
      Rails.logger.info "[CREATE COMMENTAIRE] Commentaire sauvegardé avec succès"
      redirect_to annonce_path(@commentaire.annonce), notice: "Votre commentaire a été ajouté"
    else

      Rails.logger.error "[CREATE COMMENTAIRE] Erreurs de validation: #{@commentaire.errors.full_messages}"

    end
  end

  def destroy
    @commentaire = Commentaire.find(params[:id])
    if @commentaire.user_id == Current.session.user_id
      @commentaire.destroy
      redirect_to annonce_path(@commentaire.annonce), notice: "Commentaire supprimé"
    else
      redirect_to annonce_path(@commentaire.annonce), alert: "Vous ne pouvez pas supprimer ce commentaire."
    end
  end

  private

  def commentaire_params
    params.require(:commentaire).permit(:contenu)
  end
end

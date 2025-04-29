class RemoveStatutFromAnnonce < ActiveRecord::Migration[7.2]
  def change
    remove_column :annonces, :statut, :string
  end
end

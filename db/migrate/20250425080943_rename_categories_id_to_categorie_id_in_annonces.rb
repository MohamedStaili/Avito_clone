class RenameCategoriesIdToCategorieIdInAnnonces < ActiveRecord::Migration[7.2]
  def change
    rename_column :annonces, :categories_id, :categorie_id
  end
end

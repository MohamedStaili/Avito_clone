class CreateAnnonces < ActiveRecord::Migration[7.2]
  def change
    create_table :annonces do |t|
      t.string :titre
      t.string :description
      t.decimal :prix
      t.datetime :datePublication
      t.string :etat
      t.string :statut
      t.references :user, null: false, foreign_key: true
      t.references :categories, null: false, foreign_key: true
      t.references :ville, null: false, foreign_key: true

      t.timestamps
    end
  end
end

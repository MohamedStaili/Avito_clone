class CreateMessages < ActiveRecord::Migration[7.2]
  def change
    create_table :messages do |t|
      t.string :contenu
      t.datetime :date_envoi
      t.references :expediteur, null: false, foreign_key: true
      t.references :destinateur, null: false, foreign_key: true
      t.references :annonce, null: false, foreign_key: true

      t.timestamps
    end
  end
end

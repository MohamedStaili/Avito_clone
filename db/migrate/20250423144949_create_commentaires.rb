class CreateCommentaires < ActiveRecord::Migration[7.2]
  def change
    create_table :commentaires do |t|
      t.decimal :note
      t.string :contenu
      t.datetime :date
      t.references :user, null: false, foreign_key: true
      t.references :annonce, null: false, foreign_key: true

      t.timestamps
    end
  end
end

class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :nom
      t.string :email
      t.string :password_hashe
      t.string :telephone
      t.datetime :date_inscription
      t.string :type_user
      t.string :photo_profile

      t.timestamps
    end
  end
end

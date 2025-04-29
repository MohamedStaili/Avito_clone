class RemoveDateInscriptionFromUser < ActiveRecord::Migration[7.2]
  def change
    remove_column :users, :date_inscription, :datetime
  end
end

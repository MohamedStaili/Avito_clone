class RemoveDatePublicationFromAnnonce < ActiveRecord::Migration[7.2]
  def change
    remove_column :annonces, :datePublication, :datetime
  end
end

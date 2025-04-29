class RemoveStatusFromAnnonce < ActiveRecord::Migration[7.2]
  def change
    remove_column :annonces, :status, :string
  end
end

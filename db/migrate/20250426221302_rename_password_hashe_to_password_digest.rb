class RenamePasswordHasheToPasswordDigest < ActiveRecord::Migration[7.2]
  def change
    rename_column :users, :password_hashe, :password_digest
  end
end

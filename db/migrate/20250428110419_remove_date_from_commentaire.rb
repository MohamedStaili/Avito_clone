class RemoveDateFromCommentaire < ActiveRecord::Migration[7.2]
  def change
    remove_column :commentaires, :date, :datetime
  end
end

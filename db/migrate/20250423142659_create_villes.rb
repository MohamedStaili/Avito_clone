class CreateVilles < ActiveRecord::Migration[7.2]
  def change
    create_table :villes do |t|
      t.string :nom

      t.timestamps
    end
  end
end

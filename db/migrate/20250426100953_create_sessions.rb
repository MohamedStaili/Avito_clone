class CreateSessions < ActiveRecord::Migration[7.2]
  def change
    create_table :sessions do |t|
      t.string :token
      t.string :ip_address
      t.string :user_agent
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end

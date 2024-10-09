class CreateSessions < ActiveRecord::Migration[8.0]
  def change
    create_table :sessions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :ip_address
      t.string :user_agent

      t.string :authorization_token
      t.integer :app_platform, default: 0
      t.string :app_version, default: ""

      t.timestamps
    end
  end
end

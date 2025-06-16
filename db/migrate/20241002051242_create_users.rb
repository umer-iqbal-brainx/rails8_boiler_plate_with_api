class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email_address, null: false
      t.string :password_digest, null: false

      t.string :name, default: ""
      t.string :country, default: ""
      t.integer :role, default: 0
      t.integer :status, default: 0
      t.string :verification_token, default: ""

      t.string :provider
      t.string :uid

      t.timestamps
    end
    add_index :users, :email_address, unique: true
  end
end

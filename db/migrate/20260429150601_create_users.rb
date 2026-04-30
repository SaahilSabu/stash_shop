class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      # Email has to be unique and true
      t.string :email, null: false
      t.string :password_digest, null: false
      t.integer :role, default: 0
      t.string :first_name, null: false
      t.string :last_name, null: false

      t.timestamps
    end

    add_index :users, :email, unique: true
  end
end

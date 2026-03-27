class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :name, null: false
      t.string :username, null: false
      t.string :email, null: false
      t.text :bio
      t.string :location
      t.string :website
      t.string :password_digest, null: false
      t.string :avatar_theme, null: false, default: "from-sky-500 to-indigo-500"

      t.timestamps
    end

    add_index :users, :username, unique: true
    add_index :users, :email, unique: true
  end
end

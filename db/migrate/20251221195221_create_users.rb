class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users, primary_key: :id, id: :text do |t|
      t.text :password
      t.text :role
      t.text :tenant
      t.text :username

      t.timestamps
    end
  end
end

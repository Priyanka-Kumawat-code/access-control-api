class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.string :password_digest
      t.date :date_of_birth
      t.string :role
      t.integer :organization_id
      t.boolean :parental_consent

      t.timestamps
    end
  end
end

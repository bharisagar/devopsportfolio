class CreateAssignments < ActiveRecord::Migration[8.0]
  def change
    create_table :assignments do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description
      t.text :content
      t.string :file_url
      t.string :link_url
      t.integer :status, default: 0, null: false

      t.timestamps
    end

    add_index :assignments, [:user_id, :created_at]
  end
end
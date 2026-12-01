class CreateFaces < ActiveRecord::Migration[8.1]
  def change
    create_table :faces do |t|
      t.references :user, null: false, foreign_key: true,
             index: { unique: true }
      t.string :name
      t.string :content_type
      t.binary :content

      t.timestamps
    end
  end
end

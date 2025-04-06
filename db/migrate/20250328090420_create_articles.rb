class CreateArticles < ActiveRecord::Migration[7.2]
  def change
    create_table :articles do |t|
      t.string :title
      t.text :body
      # data type | column name
      t.boolean :is_published, default: false

      t.timestamps
    end
  end
end

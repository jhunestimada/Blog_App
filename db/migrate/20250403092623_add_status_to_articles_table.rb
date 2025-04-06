class AddStatusToArticlesTable < ActiveRecord::Migration[7.2]
  def change
    add_column :articles, :status, :string, default: "Published"
  end
end

class RemoveStatusFromArticles < ActiveRecord::Migration[7.2]
  def change
    remove_column :articles, :status, :string
  end
end

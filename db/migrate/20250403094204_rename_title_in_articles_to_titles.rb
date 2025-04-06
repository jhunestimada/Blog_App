class RenameTitleInArticlesToTitles < ActiveRecord::Migration[7.2]
  def change
    rename_column :articles, :article_title, :title
  end
end

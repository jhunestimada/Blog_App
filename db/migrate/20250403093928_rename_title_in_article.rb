class RenameTitleInArticle < ActiveRecord::Migration[7.2]
  def change
    rename_column :articles, :title, :article_title
  end
end

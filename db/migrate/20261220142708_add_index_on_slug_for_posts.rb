class AddIndexOnSlugForPosts < ActiveRecord::Migration[8.1]
  def change
    add_index :posts, :slug, unique: true
  end
end

class AddStatusPublishedAtAndRemovePublishedFromPosts < ActiveRecord::Migration[8.1]
  def change
    remove_column :posts, :published, :boolean
    add_column :posts, :status, :string, default: 'draft'
    add_column :posts, :published_at, :datetime

    add_index :posts,
          [:tenant_id, :status, :published_at],
          name: "index_posts_on_tenant_status_published_at"
  end
end

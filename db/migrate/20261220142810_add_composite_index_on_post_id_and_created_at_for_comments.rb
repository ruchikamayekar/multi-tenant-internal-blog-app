class AddCompositeIndexOnPostIdAndCreatedAtForComments < ActiveRecord::Migration[8.1]
  def change
    add_index :comments, [:post_id, :created_at], name: 'index_comments_on_post_id_and_created_at'
  end
end

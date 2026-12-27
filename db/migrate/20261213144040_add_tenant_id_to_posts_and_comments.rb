class AddTenantIdToPostsAndComments < ActiveRecord::Migration[8.1]
  def change
    add_column :posts, :tenant_id, :integer
    add_index :posts, :tenant_id, unique: true

    add_column :comments, :tenant_id, :integer
    add_index :comments, :tenant_id, unique: true
  end
end

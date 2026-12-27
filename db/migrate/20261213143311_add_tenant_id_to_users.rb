class AddTenantIdToUsers < ActiveRecord::Migration[8.1]
  def change
    add_column :users, :tenant_id, :integer
    add_index :users, :tenant_id, unique: true
  end
end

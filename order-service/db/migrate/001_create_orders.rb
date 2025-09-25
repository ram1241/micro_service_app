class CreateOrders < ActiveRecord::Migration[7.0]
  def change
    create_table :orders do |t|
      t.integer :user_id, null: false
      t.string :product_name, null: false
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.timestamps
    end
    add_index :orders, :user_id
  end
end
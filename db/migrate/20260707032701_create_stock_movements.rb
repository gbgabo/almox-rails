class CreateStockMovements < ActiveRecord::Migration[8.1]
  def change
    create_table :stock_movements do |t|
      t.string :movement_type
      t.integer :quantity
      t.references :material, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end

    add_index :stock_movements, :movement_type
    add_index :stock_movements, :created_at
  end
end

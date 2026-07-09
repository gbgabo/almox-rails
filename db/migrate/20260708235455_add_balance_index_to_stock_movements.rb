class AddBalanceIndexToStockMovements < ActiveRecord::Migration[8.1]
  def change
    add_index :stock_movements, [:material_id, :movement_type, :quantity],
              name: "idx_movements_balance"
   end
end

class HardenStockMovementColumns < ActiveRecord::Migration[8.1]
  def change
    change_column_null :stock_movements, :quantity, false
    change_column_null :stock_movements, :movement_type, false

    add_check_constraint :stock_movements, "quantity > 0",
                          name: "quantity_positive"
    add_check_constraint :stock_movements,
                          "movement_type IN ('inbound','outbound')",
                          name: "movement_type_valid"
  end
end

class AddDiscountsToOrders < ActiveRecord::Migration[8.1]
  def change
    add_column :orders, :promotion_codes, :json, default: []
    add_column :orders, :discount_code, :string
  end
end

class CreateOrderItems < ActiveRecord::Migration[8.1]
  def change
    create_table :order_items do |t|
      t.references :order, null: false, foreign_key: true
      t.string :name
      t.string :size
      t.json :add_ingredients, default: []
      t.json :remove_ingredients, default: []

      t.timestamps
    end
  end
end

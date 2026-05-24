class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :external_id
      t.string :state
      t.datetime :created_at_source
      t.decimal :total_price

      t.timestamps
    end
  end
end

class CreateOrders < ActiveRecord::Migration[8.0]
  def change
    create_table :orders do |t|
      t.string :order_number
      t.string :customer_name
      t.string :state
      t.string :address
      t.string :city
      t.string :zipcode
      t.timestamps
    end
  end
end

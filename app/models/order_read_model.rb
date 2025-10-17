class OrderReadModel < ApplicationRecord
  self.table_name = "orders"

  def call(event)
    self.class.create!(
      id: event.data[:order_id],
      customer_name: event.data[:customer_name],
      state: event.data[:state],
      created_at: event.timestamp,
      updated_at: event.timestamp
    )
  end
end

class OrderProjection
  def call(event)
    case event
    when OrderSubmitted
      OrderReadModel.create!(
        order_number: event.data[:order_number],
        customer_name: event.data[:customer_name]
      )
    when OrderAddressChanged
      order = OrderReadModel.find_by(order_number: event.data[:order_number])
      order.update!(
        address: event.data[:address],
        city: event.data[:city],
        zipcode: event.data[:zipcode]  # Was missing!
      )
    end
  end
end

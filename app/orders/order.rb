class Order
  include AggregateRoot

  attr_reader :state, :order_number, :customer_name, :address, :city, :zipcode

  def initialize(order_number)
    @order_number = order_number
    @state= :new
  end

  def submit(customer_name:)
    apply OrderSubmitted.new(data: { order_number: @order_number, customer_name: customer_name })
  end

  def change_address(address:, city:, zipcode:)
    apply OrderAddressChanged.new(data: { order_number: @order_number, address: address, city: city, zipcode: zipcode })
  end

  on OrderSubmitted do |event|
    @state = :submitted
    @order_number = @order_number
    @customer_name = event.data[:customer_name]
  end

  on OrderAddressChanged do |event|
    @state = :complete
    @address = event.data[:address]
    @city = event.data[:city]
    @zipcode = event.data[:zipcode]
  end
end

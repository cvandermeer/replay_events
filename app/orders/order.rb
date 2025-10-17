class Order
  include AggregateRoot

  attr_reader :state

  def initialize
    @state= :new
  end

  def submit(customer_name:)
    apply OrderSubmitted.new(data: { customer_name: customer_name })
  end

  on OrderSubmitted do |event|
    @state = :submitted
    @customer_name = event.data[:customer_name]
  end
end

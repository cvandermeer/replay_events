class OrderRepository
  def initialize(event_store = Rails.configuration.event_store)
    @repository = AggregateRoot::Repository.new(event_store)
  end

  def with_order(order_number, &block)
    stream_name = "Order$#{order_number}"
    repository.with_aggregate(Order.new(order_number), stream_name, &block)
  end

  private

  attr_reader :repository
end

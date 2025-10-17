class OrdersController < ApplicationController
  def index
    @orders = OrderReadModel.all
  end

  def show
    @events = Rails.configuration.event_store.read.stream("Order$#{params[:order_number]}").to_a

    @order = if params[:event_id]
      @current_event = @events.find { |e| e.event_id == params[:event_id] }
      replay_order_until_event(params[:order_number], params[:event_id])
    else
      OrderReadModel.find_by(order_number: params[:order_number])
    end

    @selected_event_id = params[:event_id]
  end

  def submit
    repository = OrderRepository.new
    repository.with_order(SecureRandom.uuid) do |order|
      order.submit(customer_name: submit_params[:customer_name])
    end

    redirect_to orders_path
  end

  def edit_address
    @order = OrderReadModel.find_by(order_number: params[:id])
  end

  def change_address
    repository = OrderRepository.new
    repository.with_order(params[:order_number]) do |order|
      order.change_address(
        address: change_address_params[:address],
        city: change_address_params[:city],
        zipcode: change_address_params[:zipcode]
      )
    end

    redirect_to orders_path
  end

  private

  def replay_order_until_event(order_number, event_id)
    order = Order.new(order_number)
    events = event_store.read.stream("Order$#{order_number}")
    events.each do |event|
      order.apply(event)
      break if event.event_id == event_id
    end
    order
  end

  def submit_params
    params.require(:order).permit(:customer_name, :address, :city, :zipcode)
  end

  def change_address_params
    params.require(:order).permit(:address, :city, :zipcode)
  end
end

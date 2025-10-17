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

  def new
    @command = SubmitOrder.new
  end

  def submit
    @command = SubmitOrder.new(
      order_number: SecureRandom.uuid,
      customer_name: submit_params[:customer_name]
    )

    if @command.valid?
      repository = OrderRepository.new
      repository.with_order(@command.order_number) do |order|
        order.submit(customer_name: @command.customer_name)
      end
      redirect_to orders_path, notice: "Order created successfully"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit_address
    @order = OrderReadModel.find_by(order_number: params[:order_number])
    @command = ChangeOrderAddress.new(
      order_number: params[:order_number])
  end

  def change_address
    @command = ChangeOrderAddress.new(
      order_number: params[:order_number],
      address: change_address_params[:address],
      city: change_address_params[:city],
      zipcode: change_address_params[:zipcode]
    )

    if @command.valid?
      repository = OrderRepository.new
      repository.with_order(@command.order_number) do |order|
        order.change_address(
          address: @command.address,
          city: @command.city,
          zipcode: @command.zipcode
        )
      end
      redirect_to orders_path, notice: "Address updated successfully"
    else
      @order = OrderReadModel.find_by(order_number: params[:order_number])
      render :edit_address, status: :unprocessable_entity
    end
  end

  private

  def replay_order_until_event(order_number, event_id)
    order = Order.new(order_number)
    events = Rails.configuration.event_store.read.stream("Order$#{order_number}")
    events.each do |event|
      order.apply(event)
      break if event.event_id == event_id
    end
    order
  end

  def submit_params
    params.require(:submit_order).permit(:customer_name)
  end

  def change_address_params
    params.require(:change_order_address).permit(:address, :city, :zipcode)
  end
end

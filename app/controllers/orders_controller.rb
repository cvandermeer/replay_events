class OrdersController < ApplicationController
  def index
    @orders = OrderReadModel.all
  end

  def show
    @order = if params[:event_id]

    else
      OrderReadModel.find_by(order_number: params[:order_number])
    end
    @events = Rails.configuration.event_store.read.stream("Order$#{params[:order_number]}")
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

  def submit_params
    params.require(:order).permit(:customer_name, :address, :city, :zipcode)
  end

  def change_address_params
    params.require(:order).permit(:address, :city, :zipcode)
  end
end

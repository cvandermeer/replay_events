class OrdersController < ApplicationController
  def index
    @orders = OrderReadModel.all
  end

  def submit
    repository = OrderRepository.new
    repository.with_order(SecureRandom.uuid) do |order|
      order.submit(customer_name: order_params[:customer_name])
    end

    redirect_to orders_path
  end

  private

  def order_params
    params.require(:order).permit(:customer_name)
  end
end

class OrdersController < ApplicationController
  before_action :set_order, only: [:update]

  def index
    @orders = Order.open_orders.includes(:order_items)

    @orders.each do |order|
      order.update_column(
        :total_price,
        OrderPriceCalculator.new(order).total
      )
    end
  end

  def update
    @order.update(state: "COMPLETED")

    respond_to do |format|
      format.html { redirect_to orders_path }
      format.turbo_stream
    end
  end

  private

  def set_order
    @order = Order.find(params[:id])
  end
end
class OrdersController < ApplicationController
  def index
    @orders = current_user.orders.page(params[:page]).per(10)
    render json: @orders.map do |o|
      {
        status: o.status,
        total: o.total
      }
    end
  end

  def show
    @order = current_user.orders.find(params[:id])
    render json: {
      status: @order.status,
      total: @order.total,
      items: @order.order_items.map do |item|
        {
          product_id: item.product_id,
          quantity: item.quantity,
          unit_price: item.unit_price,
          subtotal: item.subtotal
        }
      end
    }
  end

  def create
    result = PlaceOrderService.new(user: current_user, items: order_params[:items]).call

    if result[:success]
      order = result[:order]
      render json: { status: order.status, total: order.total }, status: :created
    else
      render json: { errors: result[:errors] }, status: :unprocessable_entity
    end
  end

  private

  def order_params
    # do not permit status of order to be updated
    params.require(:order).permit(items: [:product_id, :quantity])
  end
end

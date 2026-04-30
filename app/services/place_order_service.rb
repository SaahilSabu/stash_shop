# frozen_string_literal: true

class PlaceOrderService
  class OutOfStockError < StandardError; end
  def initialize(user:, items:)
    @user = user
    @items = items
  end

  def call
    order = Order.new(user: @user, status: :pending, total: 0)
    ActiveRecord::Base.transaction do
      order.save!
      Array(@items).each do |item|
        product_id = item[:product_id] || item["product_id"]
        qty = (item[:quantity] || item["quantity"]).to_i
        product = Product.find(product_id)

        product.with_lock do
          raise OutOfStockError, "Product #{product.name} is out of stock" if product.stock < qty
          product.update!(stock: product.stock - qty)
          order.order_items.create!(
            product: product,
            quantity: qty,
            unit_price: product.price
          )
        end
      end

      order.calculate_total
    end

    order.reload
    { success: true, order: order }
  rescue OutOfStockError, StandardError => e
    { success: false, errors: e.message }
  end
end

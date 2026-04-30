# frozen_string_literal: true

class Cart < ApplicationRecord
  belongs_to :user
  has_many :cart_items
  has_many :products, through: :cart_items

  def total
    cart_items.joins(:product).sum("products.price * cart_items.quantity")
  end

  def add_item(product_id, quantity = 1)
    item = cart_items.find_or_initialize_by(product_id: product_id)
    item.quantity = (item.quantity || 0) + quantity
    item.save!
  end
end

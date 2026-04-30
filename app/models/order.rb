# frozen_string_literal: true

class Order < ApplicationRecord
  paginates_per 10

  belongs_to :user
  has_many :order_items
  has_many :products, through: :order_items

  enum :status, { pending: 0, confirmed: 1, shipped: 2, delivered: 3, cancelled: 4 }

  validates :total, presence: true, numericality: { greater_than_or_equal_to: 0 }

  def calculate_total
    total = order_items.sum("quantity * unit_price")
    update(total: total)
  end

  def cancel!
    update(status: :cancelled)
  end
end

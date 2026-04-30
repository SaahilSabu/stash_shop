# frozen_string_literal: true

class Product < ApplicationRecord
  paginates_per 10

  belongs_to :category

  has_many :order_items
  has_many :cart_items

  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :stock, numericality: { greater_than_or_equal_to: 0 }

  def in_stock?
    stock > 0
  end

  def self.search(query)
    santitized_query = sanitize_sql_like(query)
    where("name ILIKE ?", santitized_query)
  end

  def self.low_stock(threshold = 5)
    # where("stock < #{threshold}")
    # prone to sql injection
    where("stock < ?", threshold)
  end
end

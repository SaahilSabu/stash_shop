# frozen_string_literal: true

class User < ApplicationRecord
  # bcrpyt gem was commented out, this is needed for this to work
  has_secure_password

  enum :role, { customer: 0, admin: 1 }

  has_one :cart
  has_many :orders

  validates :email, presence: true, uniqueness: true
  validates :first_name, presence: true
  validates :last_name, presence: true

  def full_name
    "#{first_name} #{last_name}"
  end

  def recent_orders
    orders.where("created_at > ?", 30.days.ago)
  end
end

class Order < ApplicationRecord
  validates :user_id, presence: true
  validates :product_name, presence: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
end
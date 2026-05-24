class Order < ApplicationRecord
  has_many :order_items, dependent: :destroy

  STATES = %w[OPEN COMPLETED]

  scope :open_orders, -> { where(state: "OPEN") }

  def completed?
    state == "COMPLETED"
  end
end
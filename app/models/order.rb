class Order < ApplicationRecord
  has_many :order_items, dependent: :destroy

  STATES = %w[OPEN COMPLETED]

  scope :open_orders, -> { where(state: "OPEN") }

  serialize :promotion_codes, Array if column_names.include?("promotion_codes")

  def completed?
    state == "COMPLETED"
  end
end
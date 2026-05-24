require "json"

file = Rails.root.join("db/orders.json")

orders = JSON.parse(File.read(file))

orders.each do |data|
  order = Order.create!(
    external_id: data["id"],
    state: data["state"],
    created_at_source: data["createdAt"],
    promotion_codes: data["promotionCodes"],
    discount_code: data["discountCode"]
  )

  data["items"].each do |item|
    order.order_items.create!(
      name: item["name"],
      size: item["size"],
      add_ingredients: item["add"],
      remove_ingredients: item["remove"]
    )
  end
end
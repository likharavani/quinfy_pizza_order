class OrderPriceCalculator
  attr_reader :order, :config

  def initialize(order)
    @order = order
    @config = Rails.application.config_for(:pizza_config).deep_symbolize_keys
  end

  def total
    subtotal = calculate_items_total

    subtotal -= promotion_discount

    subtotal -= percentage_discount(subtotal)

    subtotal.round(2)
  end

  private

  def calculate_items_total
    order.order_items.sum do |item|
      pizza_price(item)
    end
  end

  def pizza_price(item)
    multiplier = config[:size_multipliers][item.size.to_sym]
    base_price = config[:pizzas][item.name.to_sym]

    extras_total = item.add_ingredients.sum do |ingredient|
      config[:ingredients][ingredient.to_sym]
    end

    ((base_price + extras_total) * multiplier)
  end

  def promotion_discount
    return 0 if order.promotion_codes.blank?

    total_discount = 0

    order.promotion_codes.each do |code|
      promotion = config[:promotions][code.to_sym]

      next unless promotion

      eligible_items = order.order_items.select do |item|
        item.name == promotion[:target] &&
          item.size == promotion[:target_size]
      end

      free_pizzas = eligible_items.count / promotion[:from]

      multiplier = config[:size_multipliers][promotion[:target_size].to_sym]
      pizza_price = config[:pizzas][promotion[:target].to_sym] * multiplier

      total_discount += free_pizzas * pizza_price
    end

    total_discount
  end

  def percentage_discount(subtotal)
    return 0 if order.discount_code.blank?

    discount = config[:discounts][order.discount_code.to_sym]

    return 0 unless discount

    subtotal * (discount[:deduction_in_percent] / 100.0)
  end
end
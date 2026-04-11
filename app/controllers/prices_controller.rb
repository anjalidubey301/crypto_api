class PricesController < ApplicationController
  def show
    symbol = params[:symbol]

    price = Rails.cache.read(cache_key(symbol))

    if price.nil?
      price = Price.find_by(symbol: symbol)&.value
    end

    if price
      render json: { symbol: symbol, price: price }
    else
      render json: { error: "Price not available" }, status: :not_found
    end
  end

  private

  def cache_key(symbol)
    "crypto_price_#{symbol}"
  end
end
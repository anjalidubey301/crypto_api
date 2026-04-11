class PricesController < ApplicationController
  def show
    symbol = params[:symbol]

    price = Rails.cache.read(cache_key(symbol))

    if price.nil?
      price = Price.find_by(symbol: symbol)&.value
      Rails.cache.write(cache_key(symbol), price, expires_in: 5.minutes) if price
    end

    if price
      render json: { symbol: symbol, price: price.to_f }
    else
      render json: { error: "Price not available" }, status: :not_found
    end
  end

  private

  def cache_key(symbol)
    "crypto_price_#{symbol}"
  end
end
class FetchPriceJob < ApplicationJob
  queue_as :default

  def perform(symbol)
    price = CryptoPriceService.new(symbol).fetch_price

    unless price
      Rails.logger.warn("Price fetch failed for #{symbol}")
      return
    end

    record = Price.find_or_initialize_by(symbol: symbol)
    record.update(value: price)

    Rails.cache.write(cache_key(symbol), price, expires_in: 5.minutes)
  end

  private

  def cache_key(symbol)
    "crypto_price_#{symbol}"
  end
end
class CryptoPriceService
  include HTTParty
  base_uri 'https://api.coingecko.com/api/v3'

  def initialize(symbol)
    @symbol = symbol
  end

  def fetch_price
    response = self.class.get("/simple/price", query: {
      ids: @symbol,
      vs_currencies: 'usd'
    })

    if response.success?
      response[@symbol]["usd"]
    else
      nil
    end
  rescue StandardError => e
    Rails.logger.error("API Error: #{e.message}")
    nil
  end
end
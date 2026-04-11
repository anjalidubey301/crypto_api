require 'rails_helper'

RSpec.describe "Prices API", type: :request do
  let(:symbol) { "bitcoin" }

  before do
    Rails.cache.clear
  end

  describe "GET /prices/:symbol" do

    context "when price is in cache" do
      it "returns cached price" do
        Rails.cache.write("crypto_price_#{symbol}", 60000)

        get "/prices/#{symbol}"

        json = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(json["price"]).to eq(60000)
      end
    end

    context "when cache is empty but DB has value" do
      it "returns DB value and writes to cache" do
        Price.create(symbol: symbol, value: 55000)

        get "/prices/#{symbol}"

        json = JSON.parse(response.body)

        expect(response).to have_http_status(:ok)
        expect(json["price"]).to eq(55000.0)

        expect(Rails.cache.read("crypto_price_#{symbol}")).to eq(55000)
      end
    end

    context "when no data available" do
      it "returns not found" do
        get "/prices/unknown"

        expect(response).to have_http_status(:not_found)
      end
    end
  end
end
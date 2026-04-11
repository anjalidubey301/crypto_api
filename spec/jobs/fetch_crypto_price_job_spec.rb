require 'rails_helper'

RSpec.describe FetchPriceJob, type: :job do
  let(:symbol) { "bitcoin" }

  describe "#perform" do
    context "when API returns price" do
      it "updates database and cache" do
        service = instance_double(CryptoPriceService)
      
        allow(CryptoPriceService).to receive(:new).with(symbol).and_return(service)
        allow(service).to receive(:fetch_price).and_return(50000)
      
        Rails.cache.clear
      
        FetchPriceJob.perform_now(symbol)
      
        expect(Price.find_by(symbol: symbol).value).to eq(50000)
      
        cached_value = Rails.cache.read("crypto_price_#{symbol}")
        expect(cached_value).to eq(50000)
      end
    end

    context "when API fails" do
      it "does not update database" do
        Price.create(symbol: symbol, value: 40000)

        service = instance_double(CryptoPriceService)
        allow(CryptoPriceService).to receive(:new).and_return(service)
        allow(service).to receive(:fetch_price).and_return(nil)

        FetchPriceJob.perform_now(symbol)

        expect(Price.find_by(symbol: symbol).value).to eq(40000)
      end
    end
  end
end
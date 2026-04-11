# 🚀 Crypto Price API (Rails)

## 📌 Overview

This is a Ruby on Rails API that fetches real-time cryptocurrency prices from the CoinGecko API, stores them in the database, and serves them using caching with a fallback mechanism.

The system ensures:
- Fast API response using cache
- Reliable data using database fallback
- Background job updates every minute
- Continuous data availability even if API fails

---

## ⚙️ Tech Stack

- Ruby on Rails (API mode)
- HTTParty (External API calls)
- Active Job (Background jobs)
- Rails Cache (Performance optimization)
- Whenever gem (Cron scheduling)
- RSpec (Testing)

---

## 🔄 How System Works

1. Background job runs every 1 minute  
2. Fetches crypto price from CoinGecko API  
3. Stores price in database  
4. Stores price in cache for fast access  
5. API first checks cache  
6. If cache is missing → fetch from database  
7. If API fails → last stored price is still available  

---

## 📡 API Endpoint

### GET /prices/:symbol

Request:
GET /prices/bitcoin

Response:
{
  "symbol": "bitcoin",
  "price": 65000.0
}

---

## ❌ Error Response

{
  "error": "Price not available"
}

---

## 💡 Key Features

- Real-time crypto price fetching
- Background job for updates
- Cache-first approach for performance
- Database fallback for reliability
- Handles external API failures gracefully

---

## 🧪 Testing

Run tests using:

bundle exec rspec

Covers:
- Job logic
- API response
- Cache behavior
- Fallback behavior

---

## 🚀 Setup

git clone <repo_url>
cd crypto_api
bundle install
rails db:create db:migrate
rails server

---

## 🕒 Scheduler

Runs every 1 minute:

every 1.minute do
  runner "FetchPriceJob.perform_later('bitcoin')"
  runner "FetchPriceJob.perform_later('ethereum')"
end

Run:
whenever --update-crontab

---

## 👨‍💻 Author

Rails API project demonstrating:
- Background jobs
- API integration
- Caching
- Fallback handling
- Testing
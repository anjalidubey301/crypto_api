class PricesController < ApplicationController
  def show
    render json: { message: "Price endpoint working" }
  end
end
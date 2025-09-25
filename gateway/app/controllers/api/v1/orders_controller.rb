class Api::V1::OrdersController < ApplicationController
  ORDER_SERVICE_URL = 'http://localhost:3002'

  def index
    response = Faraday.get("#{ORDER_SERVICE_URL}/orders")
    render json: JSON.parse(response.body), status: response.status
  end

  def show
    response = Faraday.get("#{ORDER_SERVICE_URL}/orders/#{params[:id]}")
    render json: JSON.parse(response.body), status: response.status
  end

  def create
    response = Faraday.post("#{ORDER_SERVICE_URL}/orders") do |req|
      req.headers['Content-Type'] = 'application/json'
      req.body = params.to_json
    end
    render json: JSON.parse(response.body), status: response.status
  end
end
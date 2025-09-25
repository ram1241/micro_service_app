class Api::V1::UsersController < ApplicationController
  USER_SERVICE_URL = 'http://localhost:3001'

  def index
    response = Faraday.get("#{USER_SERVICE_URL}/users")
    render json: JSON.parse(response.body), status: response.status
  end

  def show
    response = Faraday.get("#{USER_SERVICE_URL}/users/#{params[:id]}")
    render json: JSON.parse(response.body), status: response.status
  end

  def create
    response = Faraday.post("#{USER_SERVICE_URL}/users") do |req|
      req.headers['Content-Type'] = 'application/json'
      req.body = params.to_json
    end
    render json: JSON.parse(response.body), status: response.status
  end
end
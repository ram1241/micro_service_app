class OrdersController < ApplicationController
  USER_SERVICE_URL = 'http://localhost:3001'

  def index
    orders = Order.all
    render json: orders
  end

  def show
    order = Order.find(params[:id])
    render json: order
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Order not found' }, status: 404
  end

  def create
    # Validate user exists
    user_response = Faraday.get("#{USER_SERVICE_URL}/users/#{order_params[:user_id]}")
    return render json: { error: 'User not found' }, status: 422 unless user_response.status == 200

    order = Order.new(order_params)
    if order.save
      render json: order, status: 201
    else
      render json: { errors: order.errors }, status: 422
    end
  end

  private

  def order_params
    params.require(:order).permit(:user_id, :product_name, :amount)
  end
end
class PaymentsController < ApplicationController
  before_action :validate_auth
  before_action :set_payment, only: [:show]

  def index
    payments = Payment.all
    render json: payments
  end

  def show
    render json: @payment
  end

  def create
    payment = Payment.new(payment_params)
    if payment.save
      render json: payment, status: :created
    else
      render json: { errors: payment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def set_payment
    @payment = Payment.find(params[:id])
  end

  def validate_auth
    token = request.headers["Authorization"]
    unless token == "Bearer secret123"
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end

  def payment_params
    params.require(:payment).permit(:amount, :currency, :status)
  end
end
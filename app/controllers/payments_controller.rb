class PaymentsController < ApplicationController
  before_action :validate_auth
  before_action :set_payment, only: [ :show, :update, :destroy ]

  def index
    payments = Payment.all
    render json: payments
  end

  def show
    render json: @payment
  end

  def create
    result = PaymentProcessor.new(
      payment_params,
      idempotency_key: request.headers["Idempotency-Key"]
    ).call

    if result[:success]
      render json: result[:payment], status: :created
    else
      render json: { errors: result[:errors] }, status: :unprocessable_content
    end
  end

  def update
    if @payment.update(payment_params)
      render json: @payment
    else
      render json: { errors: @payment.errors.full_messages }, status: :unprocessable_content
    end
  end

  def destroy
    @payment.destroy
    render json: { message: "Payment deleted" }
  end

  private

  def set_payment
    @payment = Payment.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Payment not found" }, status: :not_found
  end

  def validate_auth
    token = request.headers["Authorization"]
    unless token == "Bearer secret123"
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end

  def payment_params
    params.require(:payment).permit(:amount, :currency, :status, :merchant_id)
  end
end

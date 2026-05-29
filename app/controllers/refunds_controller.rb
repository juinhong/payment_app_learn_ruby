class RefundsController < ApplicationController
  before_action :validate_auth
  before_action :set_payment

  def create
    refund = @payment.refunds.new(refund_params)
    if refund.save
      render json: refund, status: :created
    else
      render json: { errors: refund.errors.full_messages }, status: :unprocessable_content
    end
  end

  private

  def set_payment
    @payment = Payment.find(params[:payment_id])
  rescue ActiveRecord::RecordNotFound
    render json: { error: "Payment not found" }, status: :not_found
  end

  def validate_auth
    token = request.headers["Authorization"]
    unless token == "Bearer secret123"
      render json: { error: "Unauthorized" }, status: :unauthorized
    end
  end

  def refund_params
    params.require(:refund).permit(:amount, :status)
  end
end

# app/services/payment_processor.rb
class PaymentProcessor
  def initialize(params, idempotency_key: nil)
    @params = params
    @idempotency_key = idempotency_key
  end

  def call
    # Check idempotency key first
    if @idempotency_key
      existing = IdempotencyKey.find_by(key: @idempotency_key)
      return { success: true, payment: JSON.parse(existing.response), cached: true } if existing
    end

    payment = Payment.new(@params)
    if payment.save
      PaymentNotificationJob.perform_later(payment.id)
      
      # Store idempotency key
      if @idempotency_key
        IdempotencyKey.create(
          key: @idempotency_key,
          response: payment.to_json,
          status_code: 201
        )
      end
      { success: true, payment: payment, cached: false }
    else
      { success: false, errors: payment.errors.full_messages }
    end
  end
end

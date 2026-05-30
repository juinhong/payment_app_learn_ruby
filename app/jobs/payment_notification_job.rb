class PaymentNotificationJob < ApplicationJob
  queue_as :default

  def perform(payment_id)
    payment = Payment.find(payment_id)
    Rails.logger.info "Sending notification for payment #{payment_id} of #{payment.amount} #{payment.currency}"
  end
end
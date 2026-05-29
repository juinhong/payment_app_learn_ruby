class Payment < ApplicationRecord
  include Auditable
  
  belongs_to :merchant
  has_many :refunds

  before_save :normalize_currency
  after_create :log_payment

  private

  def normalize_currency
    self.currency = currency.upcase
  end

  def log_payment
    puts "[LOG] Payment #{id} created for amount #{amount} #{currency}"
  end

  # Scopes
  scope :pending, -> { where(status: "pending") }
  scope :succeeded, -> { where(status: "succeeded") }
  scope :large, -> { where("amount > ?", 1000) }
  scope :for_merchant, ->(merchant_id) { where(merchant_id: merchant_id) }

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :currency, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending succeeded failed] }
end
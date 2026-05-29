class Merchant < ApplicationRecord
  include Auditable
  
  has_many :payments
end
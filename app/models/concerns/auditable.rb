module Auditable
  extend ActiveSupport::Concern

  included do
    after_create :log_created
    after_update :log_updated
  end

  private

  def log_created
    Rails.logger.info "#{self.class.name} #{id} created"
  end

  def log_updated
    Rails.logger.info "#{self.class.name} #{id} updated"
  end
end

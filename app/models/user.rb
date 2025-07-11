class User < ApplicationRecord
  belongs_to :organization, optional: true
  has_secure_password
  
  ROLES = %w[admin manager member guest].freeze
  validates :email, presence: true, uniqueness: true
  validates :date_of_birth, presence: true
  validates :role, presence: true, inclusion: { in: ROLES }
  
  def age
    return unless date_of_birth
    ((Time.zone.now - date_of_birth.to_time) / 1.year.seconds).floor
  end
end

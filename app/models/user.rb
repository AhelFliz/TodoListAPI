class User < ApplicationRecord
  has_secure_password

  has_many :todos, dependent: :destroy

  validates :username, presence: true, uniqueness: true
  validates :email, presence: true, uniqueness: true

  before_create :generate_token

  private

  def generate_token
    self.token = SecureRandom.hex(32)
  end
end

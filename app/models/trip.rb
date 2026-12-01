class Trip < ApplicationRecord
  belongs_to :user
  has_many :chats, -> { order(:created_at) }, dependent: :destroy
end

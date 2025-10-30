class Customer < ApplicationRecord
  # Attach an image using ActiveStorage
  has_one_attached :image

  # Validations
  validates :full_name, presence: true
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true

  # Allow these fields to be searchable/filterable in ActiveAdmin
  def self.ransackable_attributes(auth_object = nil)
    ["id", "full_name", "phone_number", "email", "notes", "created_at", "updated_at"]
  end

  # Allow ActiveAdmin to search associated image attachments
  def self.ransackable_associations(auth_object = nil)
    ["image_attachment", "image_blob"]
  end
end

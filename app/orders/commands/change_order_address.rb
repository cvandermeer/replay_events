class ChangeOrderAddress
  include ActiveModel::Model
  include ActiveModel::Validations

  attr_accessor :order_number, :address, :city, :zipcode

  validates :address, presence: true, length: { minimum: 5 }
  validates :city, presence: true
  validates :zipcode, presence: true, length: { is: 6 }
  validate :order_must_exist

  private

  def order_must_exist
    unless OrderReadModel.exists?(order_number: order_number)
      errors.add(:order_number, "not found")
    end
  end
end

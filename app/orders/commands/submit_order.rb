class SubmitOrder
  include ActiveModel::Model
  include ActiveModel::Validations

  attr_accessor :order_number, :customer_name

  validates :customer_name, presence: true, length: { minimum: 2 }
  validate :order_number_must_be_unique

  private

  def order_number_must_be_unique
    if OrderReadModel.exists?(order_number: order_number)
      errors.add(:order_number, "already exists")
    end
  end
end

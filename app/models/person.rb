class Person < ApplicationRecord
  validates :name, presence: true
  validates :cpf, presence: true, uniqueness: true
  validate  :cpf_must_be_valid
  validates :rg, presence: true, uniqueness: true
  validates :email, uniqueness: true, allow_blank: true
  validates :whatsapp, uniqueness: true, allow_blank: true

  private

  def cpf_must_be_valid
    return if cpf.blank?
    cpf_numbers = cpf.gsub(/[^0-9]/, '')
    if cpf_numbers.length != 11
      errors.add(:cpf, "deve ter 11 dígitos")
      return
    end
    if %w[00000000000 11111111111 22222222222 33333333333 44444444444 55555555555 66666666666 77777777777 88888888888 99999999999].include?(cpf_numbers)
      errors.add(:cpf, "inválido")
    end
    # (opcional) aqui você pode implementar o cálculo dos dígitos verificadores
  end
end


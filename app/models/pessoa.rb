class Pessoa < ApplicationRecord
  validates :nome, presence: true
  validates :cpf, presence: true, uniqueness: true
  validates :rg, presence: true, uniqueness: true
  validates :email, uniqueness: true, allow_blank: true
  validates :whatsapp, uniqueness: true, allow_blank: true
end


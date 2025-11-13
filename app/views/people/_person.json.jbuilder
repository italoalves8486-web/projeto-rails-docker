json.extract! person, :id, :name, :cpf, :rg, :email, :whatsapp, :created_at, :updated_at
json.url person_url(person, format: :json)

json.extract! user, :id, :id, :password, :role, :tenant_id, :username, :created_at, :updated_at
json.url user_url(user, format: :json)

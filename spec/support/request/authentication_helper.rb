module AuthenticationHelper
  def user_auth_jwt(user)
    JWT.encode({ user_id: user.id, auth_token: user.auth_token }, Rails.application.credentials.secret_key_base)
  end

  def user_auth_headers(user)
    { "Authorization" => "Bearer #{user_auth_jwt(user)}" }
  end
end

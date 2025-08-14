module Authentication
  extend ActiveSupport::Concern

  included do
    before_action :require_authentication
    helper_method :authenticated?
  end

  class_methods do
    def allow_unauthenticated_access(**options)
      skip_before_action :require_authentication, **options
    end
  end

  private

  def authenticated?
    resume_session
  end

  def require_authentication
    resume_session || request_authentication
  end

  def resume_session
    Current.user ||= find_user_by_auth_token
  end

  def find_user_by_auth_token
    User.find_by(auth_token: parse_jwt(jwt)&.dig(:auth_token))
  end

  def jwt
    request.headers["Authorization"]&.split(" ")&.last
  end

  def request_authentication
    render json: { errors: { messages: "Unauthorized" } }, status: :unauthorized
  end

  def start_new_session_for(user)
    render json: { access_token: user_auth_jwt(user), token_type: "Bearer" }
  end

  def user_auth_jwt(user)
    JWT.encode({ user_id: user.id, auth_token: user.auth_token }, Rails.application.credentials.secret_key_base)
  end

  def terminate_session
    Current.user.generate_auth_token
    Current.user.save!
  end

  def parse_jwt(token)
    JWT.decode(token, Rails.application.credentials.secret_key_base, true, algorithm: "HS256").first
  rescue JWT::DecodeError
    nil
  end
end

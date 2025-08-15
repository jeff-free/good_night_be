class SessionsController < ApplicationController
  include Authentication
  allow_unauthenticated_access only: %i[ create ]
  rate_limit to: 10, within: 3.minutes, only: :create, with: -> { request_authentication }

  def create
    if user = User.authenticate_by(params.permit(:email_address, :password))
      start_new_session_for user
    else
      request_authentication
    end
  end

  def destroy
    terminate_session
    render json: { message: "Logged out" }
  end
end

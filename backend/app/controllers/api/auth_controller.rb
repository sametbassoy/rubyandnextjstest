module Api
  class AuthController < ApplicationController
    def login
      user = User.find_by(email: params[:email])

      if user&.authenticate(params[:password])
        render json: {
          token: "fake-jwt-token",
          user: { id: user.id, email: user.email }
        }, status: :ok
      else
        render json: { error: "Invalid credentials" }, status: :unauthorized
      end
    end
  end
end

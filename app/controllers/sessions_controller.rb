class SessionsController < ApplicationController
  skip_before_action :authenticate_user!, only: [:create]

  def create
    user = User.find_by(email: params[:email])

    if user && user.authenticate(params[:password])
      render json: {
        token: user.token,
        user: { id: user.id, username: user.username, email: user.email }
      }, status: 200
    else
      render json: { error: 'Invalid credentials' }, status: 401
    end
  end
end

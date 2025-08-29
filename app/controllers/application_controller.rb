class ApplicationController < ActionController::API
  before_action :authenticate_user!, except: [:create]

  private

  def authenticate_user!
    render json: { error: 'Unauthorized' }, status: 401 unless current_user
  end

  def current_user
    @current_user ||= User.find_by(token: extract_token)
  end

  def extract_token
    request.headers['Authorization']&.split(' ')&.last
  end
end

class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
	skip_before_action :verify_authenticity_token

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  def authorize_request
    header = request.headers['Authorization']
    token = header.split(' ').last if header

    payload = JsonWebToken.decode(token)
    @current_user = User.find(payload[:user_id])

  rescue ActiveRecord::RecordNotFound => e
    render json: { errors: e.message }, status: :unauthorized
  rescue JWT::DecodeError => e
    render json: { errors: e }, status: :unauthorized
  end
end

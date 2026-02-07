class AuthController < ApplicationController
	before_action :authorize_request, except: %i[login]

	def login
		user = User.find_by(email: params[:email])

		if user&.authenticate(params[:password])
			token = JsonWebToken.encode(user_id: user.id)
			render json: { token: token }, status: :ok
		else
			render json: { error: 'Invalid login' }, status: :unauthorized
		end
	end
end

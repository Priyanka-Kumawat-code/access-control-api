class ApplicationController < ActionController::Base
   before_action :authenticate_request

   def encode_token(payload)
     JWT.encode(payload, Rails.application.credentials.secret_key_base)
   end

   def decode_token
     auth_header = request.headers['Authorization']
     return nil unless auth_header
     token = auth_header.split(' ').last
     JWT.decode(token, Rails.application.credentials.secret_key_base, true, algorithm: 'HS256')[0]
   rescue
     nil
   end

   def authenticate_request
     decoded = decode_token
     @current_user = User.find_by(id: decoded["user_id"]) if decoded
     render json: { error: 'Unauthorized' }, status: :unauthorized unless @current_user
   end
end

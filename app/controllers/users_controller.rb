class UsersController < ApplicationController
  skip_before_action :authenticate_request, only: [:register, :login]

  def register
    user = User.new(user_params)
    if underage?(user) && !params[:parental_consent]
      return render json: { error: "Parental consent required for minors." }, status: :forbidden
    end
    if user.save
      token = encode_token({ user_id: user.id })
      render json: { token: token, user: user }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      token = encode_token({ user_id: user.id })
      render json: { token: token, user: user }, status: :ok
    else
      render json: { error: "Invalid credentials" }, status: :unauthorized
    end
  end

  def profile
    render json: { user: @current_user, age: @current_user.age }, status: :ok
  end

  private

  def user_params
    params.permit(:name, :email, :password, :password_confirmation, :date_of_birth, :role, :organization_id, :parental_consent)
  end

  def underage?(user)
    user.age && user.age < 18
  end
end


class SessionsController < ApplicationController
  before_action :redirect_if_logged_in, only: [ :new, :create ]

  def new
  end

  def create
    user = User.find_by("lower(email) = ? OR lower(username) = ?", credential, credential)

    if user&.authenticate(params[:password])
      session[:user_id] = user.id
      redirect_to timeline_path, notice: "Welcome back, #{user.name}."
    else
      flash.now[:alert] = "Invalid email/username or password."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to root_path, notice: "You have been logged out."
  end

  private

  def credential
    params[:credential].to_s.strip.downcase
  end
end

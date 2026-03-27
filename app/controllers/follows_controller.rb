class FollowsController < ApplicationController
  before_action :require_login
  before_action :set_user

  def create
    current_user.follow(@user)
    redirect_back fallback_location: user_path(@user)
  end

  def destroy
    current_user.unfollow(@user)
    redirect_back fallback_location: user_path(@user)
  end

  private

  def set_user
    @user = User.find_by!(username: params[:username])
  end
end

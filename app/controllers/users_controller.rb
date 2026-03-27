class UsersController < ApplicationController
  before_action :redirect_if_logged_in, only: [ :new, :create ]
  before_action :require_login, only: [ :index, :show, :edit, :update ]
  before_action :set_user, only: [ :show, :edit, :update ]
  before_action :require_owner, only: [ :edit, :update ]

  def index
    @users = User.where.not(id: current_user.id).order(:username)
    @suggested_users = suggested_users
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      session[:user_id] = @user.id
      redirect_to timeline_path, notice: "Your account is ready."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @posts = @user.posts.recent.includes(:user, :likes)
    @suggested_users = suggested_users
  end

  def edit
  end

  def update
    if @user.update(profile_params)
      redirect_to user_path(@user), notice: "Profile updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = User.find_by!(username: params[:username])
  end

  def require_owner
    redirect_to user_path(@user), alert: "You can only edit your own profile." unless @user == current_user
  end

  def user_params
    params.require(:user).permit(:name, :username, :email, :bio, :location, :website, :password, :password_confirmation)
  end

  def profile_params
    params.require(:user).permit(:name, :bio, :location, :website)
  end
end

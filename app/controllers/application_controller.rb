class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    return if logged_in?

    redirect_to new_session_path, alert: "Please log in to continue."
  end

  def redirect_if_logged_in
    redirect_to timeline_path if logged_in?
  end

  def suggested_users(limit = 5)
    return User.none unless current_user

    excluded_ids = current_user.following.ids + [ current_user.id ]
    User.where.not(id: excluded_ids).limit(limit)
  end
end

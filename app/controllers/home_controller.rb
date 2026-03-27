class HomeController < ApplicationController
  def index
    redirect_to timeline_path and return if logged_in?

    @recent_users = User.order(created_at: :desc).limit(4)
    @recent_posts = Post.includes(:user).recent.limit(4)
  end
end

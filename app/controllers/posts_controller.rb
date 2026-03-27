class PostsController < ApplicationController
  before_action :require_login
  before_action :set_post, only: [ :destroy ]

  def index
    @post = Post.new
    @posts = current_user.feed.includes(:user, :likes).limit(50)
    @suggested_users = suggested_users
  end

  def create
    @post = current_user.posts.build(post_params)

    if @post.save
      redirect_to timeline_path, notice: "Your post is live."
    else
      @posts = current_user.feed.includes(:user, :likes).limit(50)
      @suggested_users = suggested_users
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    if @post.user == current_user
      @post.destroy
      redirect_back fallback_location: timeline_path, notice: "Post deleted."
    else
      redirect_back fallback_location: timeline_path, alert: "You can only delete your own posts."
    end
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:content)
  end
end

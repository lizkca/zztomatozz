class ForumPostsController < ApplicationController
  before_action :require_login

  def create
    @topic = ForumTopic.find(params[:forum_topic_id])
    @post = @topic.forum_posts.build(post_params.merge(user_id: current_user.id))
    if @post.save
      redirect_to forum_topic_path(@topic)
    else
      @posts = @topic.forum_posts.includes(:user).order(:created_at)
      render "forum_topics/show", status: :unprocessable_entity
    end
  end

  private

  def post_params
    params.require(:forum_post).permit(:body)
  end

  def require_login
    redirect_to new_session_path, alert: I18n.t("auth.login_failed") unless current_user
  end
end

class ForumTopicsController < ApplicationController
  before_action :require_login, only: [ :new, :create ]

  def index
    @topics = ForumTopic.order(updated_at: :desc).limit(100)
  end

  def show
    @topic = ForumTopic.find(params[:id])
    @posts = @topic.forum_posts.includes(:user).order(:created_at)
    @post = ForumPost.new
  end

  def new
    @topic = ForumTopic.new
  end

  def create
    @topic = ForumTopic.new(topic_params.merge(user_id: current_user.id))
    if @topic.save
      redirect_to @topic
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def topic_params
    params.require(:forum_topic).permit(:title)
  end

  def require_login
    redirect_to new_session_path, alert: I18n.t("auth.login_failed") unless current_user
  end
end

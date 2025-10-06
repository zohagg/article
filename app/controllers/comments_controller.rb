class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_article

  def create
    @comment = @article.comments.build(comment_params)
    @comment.user = current_user
    if @comment.save
      redirect_to article_path(@article), notice: "Comment added!"
    else
      redirect_to article_path(@article), alert: "Comment cannot be blank."
    end
  end

  def destroy
    @comment = @article.comments.find(params[:id])
    if @comment.user == current_user
      @comment.destroy
      redirect_to article_path(@article), notice: "Comment deleted."
    else
      redirect_to article_path(@article), alert: "Not authorized."
    end
  end

  private

  def set_article
    @article = Article.find(params[:article_id])
  end

  def comment_params
    params.require(:comment).permit(:content)
  end
end

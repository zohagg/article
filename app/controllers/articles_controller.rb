class ArticlesController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_article, only: [:show, :edit, :update, :destroy]

  def index
    @articles = Article.all.order(created_at: :desc)
  end

  def my_articles
    @articles = current_user.articles.order(created_at: :desc)
  end

  def new
    @article = current_user.articles.build
  end

  def create
    @article = current_user.articles.build(article_params)
    if @article.save
      redirect_to my_articles_articles_path, notice: "Article created successfully."
    else
      render :new
    end
  end

  def show
  end

  def edit
    # only allow owner to edit
    redirect_to articles_path, alert: "Not authorized" unless @article.user == current_user
  end

  def update
    if @article.user == current_user
      if @article.update(article_params)
        redirect_to @article, notice: "Article updated successfully."
      else
        render :edit
      end
    else
      redirect_to articles_path, alert: "Not authorized"
    end
  end

  def destroy
    if @article.user == current_user
      @article.destroy
      redirect_to my_articles_articles_path, notice: "Article deleted successfully."
    else
      redirect_to my_articles_articles_path, alert: "Not authorized"
    end
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :content, :image)
  end
end


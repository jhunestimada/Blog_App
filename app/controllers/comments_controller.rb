class CommentsController < ApplicationController
  before_action :set_id

  def index

    @comments = @article.comments

  end
  
  def show

    @comment = @article.comments.find(params[:id])
 
    #   @article = Article.find(params[:article_id])
    #   @comment = Comment.find(params[:id])

  end
  
  
  def create

    @comment = @article.comments.build(comment_params)

    if @comment.save
      redirect_to article_path(@article), notice: "Comment added."
    else
      flash[:alert] = 'Failed to create a comment.'
      render 'articles/show', status: :unprocessable_entity
    end 
  end

  def edit

    @comment = @article.comments.find(params[:id])

                                      # @article = Article.find(params[:article_id])
                                      # @comment = Comment.find(params[:id])
 
  end 

  def update

  @comment = @article.comments.find(params[:id])

    if @comment.update(comment_params)
      redirect_to article_path(@article), notice: "Comment updated!"
    else
      render :edit, status: :unprocessable_entity
    end
    
  end

                                        # @article = Article.find(params[:article_id])
                                        # @comment = @article.comments.find(params[:id])

                                        # if @comment.update(comment_params)
                                        #   redirect_to @article,  notice: "Comment updated!"
                                        # else
                                        #   redirect_to @article, alert: "Update failed"
                                        # end


  def destroy

    @comment = @article.comments.find(params[:id])
    @comment.destroy
    redirect_to article_path(@article), notice: "Comment deleted."

                                          # @comment.destroy
                                          # redirect_to root_path, status: :see_other, notice: "Comment deleted."
  
  end

  private
    def comment_params
      params.require(:comment).permit(:commenter, :body)
      
    end


  def set_id
    @article = Article.find(params[:article_id])
                                         # @comment = Comment.find(params[:id])
  end

end

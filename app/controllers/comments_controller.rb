class CommentsController < ApplicationController
  before_action :authenticate_user!

  before_action :set_post
  before_action :set_comment,
                only: [:update, :destroy]

  before_action :authorize_comment!,
                only: [:update, :destroy]

  def create
    @comment = @post.comments.build(
      comment_params.merge(user: current_user, tenant_id: current_user.tenant_id)
    )

    respond_to do |format|
      if @comment.save
        format.html do
          redirect_to post_path(@post),
                      notice: "Comment added successfully."
        end

        format.json do
          render json: {
            data: @comment.as_json(
              include: {
                user: { only: [:id, :name] }
              }
            )
          }, status: :created
        end
      else
        format.html do
          redirect_to post_path(@post),
                      alert: "Unable to add comment."
        end

        format.json do
          render json: {
            errors: @comment.errors.to_hash
          }, status: :unprocessable_entity
        end
      end
    end
  end

  def update
    respond_to do |format|
      if @comment.update(comment_params)
        format.html do
          redirect_to post_path(@post),
                      notice: "Comment updated."
        end

        format.json do
          render json: { data: @comment }
        end
      else
        format.html do
          redirect_to post_path(@post),
                      alert: "Unable to update comment."
        end

        format.json do
          render json: {
            errors: @comment.errors.to_hash
          }, status: :unprocessable_entity
        end
      end
    end
  end

  def destroy
    @comment.destroy

    respond_to do |format|
      format.html do
        redirect_to post_path(@post),
                    notice: "Comment deleted."
      end

      format.json do
        head :no_content
      end
    end
  end

  private

  def set_post
    @post = Post.published.find_by!(slug: params[:post_slug])
  end

  def set_comment
    @comment = @post.comments.find(params[:id])
  end

  def authorize_comment!
    head :forbidden unless @comment.user_id == current_user.id
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
class PostsController < ApplicationController
  before_action :authenticate_user!,
                except: [:index, :show]

  before_action :set_post,
                only: [:show, :edit, :update, :destroy]

  before_action :authorize_post!,
                only: [:edit, :update, :destroy]

  def index
    @posts = Post.published
                  .includes(:user)
                  .recent

    respond_to do |format|
      format.html

      format.json do
        render json: {
          data: @posts.as_json(
            only: [:id, :title, :slug, :body, :created_at],
            include: {
              user: {
                only: [:id, :name]
              }
            }
          )
        }
      end
    end
  end

  def show
    @comments = @post.comments
                      .includes(:user)
                      .recent

    respond_to do |format|
      format.html

      format.json do
        render json: {
          data: @post.as_json(
            only: [:id, :title, :slug, :body, :published, :created_at],
            include: {
              user: {
                only: [:id, :name]
              },
              comments: {
                only: [:id, :body, :created_at],
                include: {
                  user: {
                    only: [:id, :name]
                  }
                }
              }
            }
          )
        }
      end
    end
  end

  def new
    @post = current_user.posts.build
  end

  def create
    @post = current_user.posts.build(post_params)

    respond_to do |format|
      if @post.save
        format.html do
          redirect_to post_path(@post),
                      notice: "Post created successfully."
        end

        format.json do
          render json: { data: @post },
                  status: :created
        end
      else
        format.html do
          render :new, status: :unprocessable_entity
        end

        format.json do
          render json: {
            errors: @post.errors.to_hash
          }, status: :unprocessable_entity
        end
      end
    end
  end

  def edit
  end

  def update
    respond_to do |format|
      if @post.update(post_params)
        format.html do
          redirect_to post_path(@post),
                      notice: "Post updated successfully."
        end

        format.json do
          render json: { data: @post }
        end
      else
        format.html do
          render :edit, status: :unprocessable_entity
        end

        format.json do
          render json: {
            errors: @post.errors.to_hash
          }, status: :unprocessable_entity
        end
      end
    end
  end

  def destroy
    @post.destroy

    respond_to do |format|
      format.html do
        redirect_to posts_path,
                    notice: "Post deleted successfully."
      end

      format.json do
        head :no_content
      end
    end
  end

  private

  def set_post
    @post = Post.find_by!(slug: params[:slug])

    unless @post.published? || @post.user_id == current_user&.id
      raise ActiveRecord::RecordNotFound
    end
  end

  def authorize_post!
    head :forbidden unless @post.user_id == current_user.id
  end

  def post_params
    params.require(:post).permit(:title, :body, :published)
  end
end
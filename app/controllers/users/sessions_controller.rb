# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
  layout "devise"
  respond_to :html, :json

  protected
  def after_sign_out_path_for(resource_or_scope)
    new_user_session_path
  end

  # private

  # def respond_with(resource, _opts = {})
  #   respond_to do |format|
  #     format.html do
  #       redirect_to after_sign_in_path_for(resource)
  #     end

  #     format.json do
  #       render json: {
  #         data: {
  #           id: resource.id,
  #           email: resource.email,
  #           name: resource.name
  #         }
  #       }, status: :ok
  #     end
  #   end
  # end

  # def respond_to_on_destroy
  #   respond_to do |format|
  #     format.html do
  #       redirect_to root_path
  #     end

  #     format.json do
  #       head :no_content
  #     end
  #   end
  # end
end

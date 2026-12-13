# frozen_string_literal: true

class Users::RegistrationsController < Devise::RegistrationsController
  layout "devise"
  respond_to :html, :json

  private

  def sign_up_params
    params.require(:user).permit(
      :name,
      :email,
      :password,
      :password_confirmation
    )
  end

  def respond_with(resource, _opts = {})
    respond_to do |format|
      format.html do
        if resource.persisted?
          redirect_to root_path,
                      notice: "Account created successfully."
        else
          render :new, status: :unprocessable_entity
        end
      end

      format.json do
        if resource.persisted?
          render json: {
            data: {
              id: resource.id,
              email: resource.email,
              name: resource.name
            }
          }, status: :created
        else
          render json: {
            errors: resource.errors.to_hash
          }, status: :unprocessable_entity
        end
      end
    end
  end
end

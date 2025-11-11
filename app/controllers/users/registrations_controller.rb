class Users::RegistrationsController < Devise::RegistrationsController
  before_action :configure_sign_up_params, only: [ :create ]
  def create
    super do |resource|
      if params[:user][:profile].present?
        resource.profile.attach(params[:user][:profile])
        Rails.logger.info "Profile attached!"
      else
        Rails.logger.info "No profile uploaded"
      end
    end
  end

  private

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [ :profile ])
  end
end

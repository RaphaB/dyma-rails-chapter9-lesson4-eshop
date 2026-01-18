module Users
  class ProfilesController < ApplicationController
    def show
      @user = Current.user
    end

    def update
      @user = Current.user
      @user.assign_attributes(user_params)

      if @user.save
        flash[:success] = "Vos informations ont bien été mises à jour."
        redirect_to users_profile_path
      else
        flash.now[:error] = @user.errors.full_messages.to_sentence
        render :show, status: :unprocessable_entity
      end
    end

    private

    def user_params
      params.require(:user).permit(
        :first_name,
        :last_name,
        :email,
        :phone,
        :street,
        :city,
        :zipcode,
        :country
      )
    end
  end
end

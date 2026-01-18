module Users
  class PasswordsController < ApplicationController
    def update
      @user = Current.user
      current_password = params[:user][:current_password]

      unless @user.authenticate(current_password)
        flash[:error] = "Mot de passe incorrect."
        return redirect_to users_profile_path
      end

      @user.update(password_params)

      if @user.save
        flash[:success] = "Mot de passe mis à jour."
      else
        flash[:error] = @user.errors.full_messages.to_sentence
      end

      redirect_to users_profile_path
    end

    private

    def password_params
      params.require(:user).permit(:password, :password_confirmation)
    end
  end
end

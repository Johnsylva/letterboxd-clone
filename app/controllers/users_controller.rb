class UsersController < ApplicationController
    def index
        @users = User.all
        render :index
    end

    def create
        @user = User.create(
            username: params[:username],
            email: params[:email],
            password: params[:password],
        )

        render :show
    end
end

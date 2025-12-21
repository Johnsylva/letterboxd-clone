class MoviesController < ApplicationController
    def index
        @movies = Movie.all
        render :index
    end

    def create
        @movie = Movie.create(
            title: params[:title],
            release_year: params[:release_year],
            description: params[:description],
            poster_url: params[:poster_url],
        )

        render :show
    end
end

require "test_helper"

class MoviesControllerTest < ActionDispatch::IntegrationTest
  # test "the truth" do
  #   assert true
  # end

  test "index" do
    get "/movies.json"
    assert_response 200

    data = JSON.parse(response.body)
    assert_equal Movie.count, data.length
  end

  test "create" do
    assert_difference "Movie.count", 1 do
      post "/movies.json", params: {title: "Fools Die Fast", release_year: "1950", description: "A story set in the 1950s about two people who find a way out of their respective problems through the love they develop for one another.", poster_url: "https://watch.plex.tv/movie/fools-die-fast"}
      assert_response 200
    end
  end
end

class RatingsController < ApplicationController
  def create
    @product = Product.find(rating_params[:product_id])
    @rating = Current.user.ratings.new(product: @product, rating: rating_params[:rating])

    save_rating
  end

  def update
    @rating = Current.user.ratings.find(params[:id])
    @product = @rating.product
    @rating.rating = rating_params[:rating]

    save_rating
  end

  private

  def save_rating
    if @rating.save
      status = :ok
    else
      status = :unprocessable_content
    end

    render turbo_stream: turbo_stream.replace(
      helpers.dom_id(@product, :rating_form),
      partial: "ratings/form",
      locals: { rating: @rating }
    ), status: status
  end

  def rating_params
    params.expect(rating: [ :rating, :product_id ])
  end
end

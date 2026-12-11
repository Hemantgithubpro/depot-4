class RatingsController < ApplicationController
  def create
    @rating = Current.user.ratings.new(rating_params)

    @rating.save!
    redirect_to @rating.product
  end

  def update
    @rating = Current.user.ratings.find(params[:id])

    @rating.update!(rating: rating_params[:rating])
    redirect_to @rating.product
  end

  private

  def rating_params
    params.expect(rating: [ :rating, :product_id ])
  end
end

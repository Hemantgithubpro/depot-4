class RatingsController < ApplicationController
  def create
    @rating = Current.user.ratings.find_or_initialize_by(product_id: params[:product_id])

    if @rating.update(rating: params[:rating])
      redirect_to product_path(@rating.product), notice: "Rating saved."
    else
      redirect_to product_path(@rating.product), alert: @rating.errors.full_messages
    end
  end

  def index
  end

  def show
  end
end

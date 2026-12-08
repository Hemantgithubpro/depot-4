module Admin
  class CategoriesController < ApplicationController
    before_action :require_admin

    def index
      @categories = Category.order(:name)
    end

    def books
      @category = Category.find(params.expect(:id))
      category_ids = [ @category.id ] + @category.sub_categories.ids
      @products = Product.where(category_id: category_ids).includes(:category)
    end
  end
end

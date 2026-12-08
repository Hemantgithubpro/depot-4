module Admin
  class CategoriesController < ApplicationController
    before_action :require_admin

    def index
      @categories = Category.order(:name)
    end
  end
end

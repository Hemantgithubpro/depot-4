class AdminController < ApplicationController
  before_action :require_admin

  def index
    @total_orders = Order.count
  end
end

module Admin
  class ReportsController < ApplicationController
    before_action :require_admin

    def index
      @from_date = parse_date(params[:from]) || 5.days.ago.to_date
      @to_date = parse_date(params[:to]) || Date.current

      @orders = Order.includes(:user, :line_items).by_date(@from_date, @to_date).order(created_at: :desc)
    end

    private
      def parse_date(value)
        Date.parse(value) if value.present?
      rescue Date::Error
        nil
      end
  end
end

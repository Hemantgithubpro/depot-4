class ApplicationController < ActionController::Base
  around_action :record_response_time
  before_action :set_i18n_locale_from_params
  before_action :register_page_hit
  before_action :check_user_inactivity

  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  include ActiveStorage::SetCurrent

    def set_i18n_locale_from_params
      if params[:locale]
        if I18n.available_locales.map(&:to_s).include?(params[:locale])
          I18n.locale = params[:locale]
        else
          flash.now[:notice] =
            "#{params[:locale]} translation not available"
          logger.error flash.now[:notice]
        end
      end
    end

  private
    def register_page_hit
      return unless request.format.html?

      @hit_count = request.get? ? HitCounter.register_hit(request.path) : HitCounter.current_hits(request.path)
    end

    def require_admin
      return if Current.user&.admin?
      redirect_to store_index_path
    end

    def record_response_time
      started_at = Time.now

      yield

      ended_at = Time.now
      elapsed_time = ((ended_at - started_at) * 1000).round(2)
      response.headers["x-responded-in"] = "#{elapsed_time}ms"
    end

    def check_user_inactivity
      return unless authenticated?

      if session[:last_activity_at] && (Time.current.to_i - session[:last_activity_at].to_i) > 5.minutes
        terminate_session
        reset_session
        redirect_to new_session_path
      else
        session[:last_activity_at] = Time.current.to_i
      end
    end
end

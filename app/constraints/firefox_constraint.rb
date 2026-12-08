class FirefoxConstraint
  def allowed_browser?(request)
    is_browser_firefox = request.user_agent.to_s.include?("Firefox")
    is_root_page = request.path == "/"

    return false if is_browser_firefox && !is_root_page

    true
  end
end

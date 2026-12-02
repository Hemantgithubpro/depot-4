class UsersController < ApplicationController
  layout "myorders", only: %i[ orders line_items ]

  LINE_ITEMS_PER_PAGE = 5

  before_action :set_user, only: %i[ show edit update destroy ]

  # GET /users or /users.json
  def index
    @users = User.order(:name)
  end

  def orders
    redirect_to new_session_path unless Current.user.present?
    @orders = Current.user.orders.includes(line_items: :product).order(created_at: :desc)
    # @orders = Current.user.orders.includes(line_items: :product).order(created_at: :desc) if Current.user.present?
  end

  def line_items
    redirect_to new_session_path unless Current.user.present?
    @line_items = Current.user.line_items.includes(:product, :order).order(created_at: :desc).paginate(page: params[:page], per_page: LINE_ITEMS_PER_PAGE)
  end

  # GET /users/1 or /users/1.json
  def show
  end

  # GET /users/new
  def new
    @user = User.new
    @user.build_address
  end

  # GET /users/1/edit
  def edit
    @user.build_address unless @user.address
  end

  # POST /users or /users.json
  def create
    @user = User.new(user_params)

    respond_to do |format|
      if @user.save
        format.html { redirect_to users_url,
          notice: "User #{@user.name} was successfully created." }
        format.json { render :show, status: :created, location: @user }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @user.errors,
          status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /users/1 or /users/1.json
  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to users_url,
          notice: "User #{@user.name} was successfully updated." }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @user.errors,
          status: :unprocessable_entity }
      end
    end
  end

  # DELETE /users/1 or /users/1.json
  def destroy
    @user.destroy!

    respond_to do |format|
      format.html { redirect_to users_path, status: :see_other,
        notice: "User #{@user.name} deleted" }
      format.json { head :no_content }
    end
  end

  rescue_from "User::Error" do |exception|
    redirect_to users_url, notice: exception.message
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.expect(user: [ :name, :email_address, :password, :password_confirmation, address_attributes: [ :state, :city, :country, :pincode ] ])
    end
end

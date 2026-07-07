class Admin::MenusController < ApplicationController
  before_action :require_admin
  before_action :set_menu, only: [:show, :edit, :update, :destroy]

  def index
    @menus = Menu.all
  end

  def show
  end

  def new
    @menu = Menu.new
  end

  def create
    @menu= Menu.new(menu_params)

    if @menu.save
      redirect_to admin_menus_path, notice: "メニューを追加しました"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @menu.update(menu_params)
      redirect_to admin_menus_path, notice: "メニューを更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @menu.destroy
    redirect_to admin_menus_path, notice: "メニューを削除しました"
  end

  private

  def set_menu
    @menu = Menu.find(params[:id])
  end

  def menu_params
    params.require(:menu).permit(:name, :description, :price)
  end

end

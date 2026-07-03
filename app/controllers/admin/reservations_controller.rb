class Admin::ReservationsController < ApplicationController
  before_action :require_admin
  before_action :set_reservation, only: [:show, :update]
  def index
    @reservations = Reservation.all.order(date: :asc)
  end

  def show
  end

  def update
  if @reservation.update(status: params[:reservation][:status])
    redirect_to admin_reservation_path(@reservation), notice: "予約ステータスを更新しました"
  else
    render :show, status: :unprocessable_entity
  end

  private

  def set_reservation
    @reservation = Reservation.find(params[:id])
  end

  def require_admin
    unless current_user&.role == "admin"
      redirect_to root_path, alert: "管理者権限が必要です"
    end
  end

end

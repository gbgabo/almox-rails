class StockMovementsController < ApplicationController
  def new
    @stock_movement = StockMovement.new(
      material_id: params[:material_id],
      movement_type: params[:movement_type]
    )
    @materials = Material.alphabetical
  end

  def create
    material = Material.lock.find(stock_movement_params[:material_id])

    @stock_movement = material.stock_movements.new(stock_movement_params)
    @stock_movement.user = current_user

    if @stock_movement.save
      redirect_to materials_path, notice: "Movimento registrado com sucesso."
    else
      @materials = Material.alphabetical
      render :new, status: :unprocessable_entity
    end
  rescue ActiveRecord::RecordNotFound
    redirect_to materials_path, alert: "Material não encontrado."
  end

  private

  def stock_movement_params
    params.require(:stock_movement).permit(:material_id, :movement_type, :quantity)
  end
end

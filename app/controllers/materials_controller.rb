class MaterialsController < ApplicationController
  before_action :set_material, only: %i[ show edit update destroy ]

  # GET /materials or /materials.json
  def index
    materiais = Material.search_by_name(params[:q]).alphabetical
    @pagy, @materials = pagy(materiais, limit: 10)

    ids = @materials.map(&:id)
    @balances = StockMovement
      .where(material_id: ids)
      .group(:material_id)
      .sum(Arel.sql("CASE WHEN movement_type = 'inbound' THEN quantity ELSE -quantity END"))
    @balances.default = 0

    @movement_counts = StockMovement.where(material_id: ids).group(:material_id).count
    @movement_counts.default = 0
  end

  # GET /materials/1 or /materials/1.json
  def show
    movimentos = @material.stock_movements.includes(:user).order(created_at: :desc)
    @pagy, @movements = pagy(movimentos, items: 10)
  end

  # GET /materials/new
  def new
    @material = Material.new
  end

  # GET /materials/1/edit
  def edit
  end

  # POST /materials or /materials.json
  def create
    @material = Material.new(material_params)

    respond_to do |format|
      if @material.save
        format.html { redirect_to @material, notice: "Material was successfully created." }
        format.json { render :show, status: :created, location: @material }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @material.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /materials/1 or /materials/1.json
  def update
    respond_to do |format|
      if @material.update(material_params)
        format.html { redirect_to @material, notice: "Material was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @material }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @material.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /materials/1 or /materials/1.json
  def destroy
    @material.destroy!

    respond_to do |format|
      format.html { redirect_to materials_path, notice: "Material was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
    rescue ActiveRecord::RecordNotDestroyed
      respond_to do |format|
        format.html { redirect_to materials_path, alert: @material.errors.full_messages.to_sentence, status: :see_other }
        format.json do
          render json: { errors: @material.errors.full_messages },
                 status: :unprocessable_entity
        end
      end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_material
      @material = Material.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def material_params
      params.expect(material: [ :name ])
    end
end

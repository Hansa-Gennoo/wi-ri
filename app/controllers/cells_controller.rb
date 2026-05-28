class CellsController < ApplicationController
  def index
    rows = 10
    cols = 10

    rows.times do |row|
      cols.times do |col|
        Cell.find_or_create_by(row: row, column: col) do |cell|
          cell.status = :open
        end
      end
    end

    @cells = Cell.all
  end

  def update
    @cell = Cell.find(params[:id])

    if @cell.update(cell_params)
      render json: @cell
    else
      render json: { errors: @cell.errors }, status: :unprocessable_entity
    end
  end

  private

  def cell_params
    params.require(:cell).permit(:status, :notified)
  end
end

class DoctorsController < ApplicationController
  def index
    render json: Doctor.all
  end

  def available
    render json: Doctor.all # Simdilik hepsi musait
  end
end

class AppointmentsController < ApplicationController
  def create
    @appointment = Appointment.new(appointment_params)
    if @appointment.save
      render json: { message: "Randevu olusturuldu", data: @appointment }, status: :created
    else
      render json: { error: @appointment.errors }, status: 422
    end
  end

  private
  def appointment_params
    params.require(:appointment).permit(:doctor_id, :patient_name, :start_time)
  end
end

class Appointment < ApplicationRecord
  belongs_to :doctor
  
  # Durumlar: beklemede, onaylandi, iptal
  enum :status, { pending: 0, confirmed: 1, cancelled: 2 }, default: :pending

  validates :patient_name, presence: true
  validates :start_time, presence: true
  
  # Ozel Validasyon: Ayni saatte cakisma kontrolu
  validate :doctor_availability, on: :create

  private

  def doctor_availability
    # Eger ayni doktorun, ayni saatte, iptal edilmemis bir randevusu varsa hata ver
    if doctor.appointments.where(start_time: start_time).where.not(status: :cancelled).exists?
      errors.add(:start_time, "Bu saatte doktor dolu!")
    end
  end
end

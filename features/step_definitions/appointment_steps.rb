require 'minitest/autorun'

Given('Sistemde {string} adinda bir doktor var') do |doctor_name|
  @doctor = Doctor.create!(name: doctor_name, branch: 'Genel Cerrahi', title: 'Op. Dr.')
end

When('Hasta {string} icin yarin saat {string} tarihine randevu talep ederse') do |doctor_name, time_str|
  tomorrow = Date.tomorrow.to_s
  full_time = "#{tomorrow}T#{time_str}:00"
  
  post '/appointments', { 
    appointment: { 
      doctor_id: @doctor.id, 
      patient_name: 'Test Hastasi', 
      start_time: full_time 
    } 
  }
end

Then('Sistem randevuyu onaylamalidir') do
  # Minitest syntax: assert_equal beklenti, gercek

  assert_equal 201, last_response.status
end

Then('Cevap olarak {string} mesaji donmelidir') do |expected_message|
  json_response = JSON.parse(last_response.body)
  # Minitest syntax: assert_includes icinde_var_mi, aranan

  assert_includes json_response['message'], expected_message
end

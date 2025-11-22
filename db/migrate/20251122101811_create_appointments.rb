class CreateAppointments < ActiveRecord::Migration[8.1]
  def change
    create_table :appointments do |t|
      t.references :doctor, null: false, foreign_key: true
      t.string :patient_name
      t.datetime :start_time
      t.integer :status

      t.timestamps
    end
  end
end

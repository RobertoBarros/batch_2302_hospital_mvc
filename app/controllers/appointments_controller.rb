require_relative '../views/appointments_view'

class AppointmentsController

  def initialize(appointment_repository, patient_repository, doctor_repository)
    @appointment_repository = appointment_repository
    @patient_repository = patient_repository
    @doctor_repository = doctor_repository

    @view = AppointmentsView.new
    @doctors_view = DoctorsView.new
    @patients_view = PatientsView.new
  end

  def create
    # Listar e selecionar um doctor
    doctors = @doctor_repository.all
    @doctors_view.list(doctors)
    index = @doctors_view.ask_index
    doctor = doctors[index]

    # Listar e selecionar um patient
    patients = @patient_repository.all
    @patients_view.list(patients)
    index = @patients_view.ask_index
    patient = patients[index]

    # Perguntar a data da consulta
    date = @view.ask_date

    # Instanciar um appointment
    appointment = Appointment.new(patient:, doctor:, date:)

    # Adicionar o appointment ao repository
    @appointment_repository.add(appointment)
  end

  def list
    appointments = @appointment_repository.all
    @view.list(appointments)
  end

end

class Appointment

  attr_accessor :id
  attr_reader :patient, :doctor, :date

  def initialize(attributes = {})
    @id = attributes[:id]
    @patient = attributes[:patient]
    @doctor = attributes[:doctor]
    @date = attributes[:date]


  end
end

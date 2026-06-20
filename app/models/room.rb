class Room
  attr_reader :number, :capacity, :patients
  attr_accessor :id

  def initialize(attributes = {})
    @id = attributes[:id]
    @number = attributes[:number]
    @capacity = attributes[:capacity] || 0
    @patients = []
  end

  def add_patient(patient)
    @patients << patient
    patient.room = self
  end
end


# roberto = Patient.new(name: "Roberto", age: 20)
# room123 = Room.new(number: 123, capacity: 2)

# room123.add_patient(roberto)

class Player
  attr_accessor :type, :guess, :role, :secret_code

  def initialize(type, role)
    @type = type
    @role = role
    @guess = []
  end

  def set_guess(array)
    @guess << array
  end

  def get_guess
    @guess.last
  end

  def set_secret_code(code)
    @secret_code = code
  end

  def generate_code
    @secret_code = []
    @valid_codes = [1, 2, 3, 4, 5, 6]
    4.times do |i|
      @secret_code[i] = @valid_codes[rand(6)]
    end
  end
end

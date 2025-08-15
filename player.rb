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

  def hit_count(code, guess)
    @code_hit = []
    @guess_hit = []
    @total_hit = 0
    @exact_hit = 0

    code.each_with_index do |item, index|
      @exact_hit += 1 if guess[index] == item
    end

    return 1 if @exact_hit == 4

    6.times do |i|
      @code_hit << code.count(i + 1)
      @guess_hit << guess.count(i + 1)
      @total_hit += [@code_hit[i], @guess_hit[i]].min
    end

    [@exact_hit, @total_hit - @exact_hit]
  end
end



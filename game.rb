require_relative 'player'

class Game
  attr_reader :guesser, :checker, :choice, :guess

  def ask_choice
    puts "Enter \"G\" to play guesser and enter \"C\" to play checker:"
    @choice = gets.chomp
  end

  def initialize_players
    ask_choice()

    case @choice
    when "G"
      @guesser = Player.new("human", "guesser")
      @checker = Player.new("computer", "checker")
    when "C"
      @guesser = Player.new("computer", "guesser")
      @checker = Player.new("human", "checker")
    end

  end

  def play
    if @guesser.type == "human"
      @checker.generate_code
      puts "Enter your guess(eg:1111):"
      @guess = gets.chomp.chars.map(&:to_i)
    end
  end

  

end
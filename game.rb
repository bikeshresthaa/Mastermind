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
    initialize_players()

    if @guesser.type == "human"
      @checker.generate_code
      puts "Enter your guess(eg:1111):"
      12.times do |i|
        if i != 12
          puts "Attempt #{i+1}:"
          @guess = gets.chomp.chars.map(&:to_i)
          @guesser.set_guess(@guess)
          print "Your guess: #{@guesser.get_guess()}    "
          @feedback = @checker.hit_count(@checker.secret_code, @guesser.get_guess())
          print "#{@feedback[0]}B, #{@feedback[1]}W"
          puts ""
          
          if @feedback == 1
            puts "you winn"
            print "#{@checker.secret_code}"
            
            break
          end
        else
          print "You Lost! The code was: #{@checker.secret_code}"
        end
      end  
    end
  end
end


game = Game.new()
game.play()
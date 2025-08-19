require_relative 'player'
require_relative 'computer_player'

class Game
  MAX_ATTEMPTS = 13
  attr_reader :guesser, :checker

  def ask_choice
    puts 'Enter "G" to play guesser and "C" to play checker:'
    gets.chomp.upcase
  end

  def initialize_players
    choice = ask_choice
    case choice
    when "G"
      @guesser = Player.new("human", "guesser")
      @checker = Player.new("computer", "checker")
    when "C"
      @guesser = ComputerPlayer.new("computer", "guesser")
      @checker = Player.new("human", "checker")
    end
  end

  def game_loop
    MAX_ATTEMPTS.times do |i|
      puts "Attempt #{i+1}:"
      guess = @guesser.type == "human" ? human_guess : @guesser.make_guess
      feedback = @checker.hit_count(@checker.secret_code, guess)

      @guesser.prune_set(feedback) if @guesser.type == "computer"

      display_feedback(guess, feedback)

      if solved?(feedback)
        winner = @guesser.type == "human" ? "You" : "Computer"
        puts "#{winner} win!"
        puts "Secret code: #{@checker.secret_code}"
        return
      end
    end

    # If we reach here, max attempts exhausted
    loser = @guesser.type == "human" ? "You" : "Computer"
    puts "#{loser} lost! Secret code: #{@checker.secret_code}"
  end

  def human_guess
    puts "Enter your guess (e.g., 1234):"
    guess = gets.chomp.chars.map(&:to_i)
    @guesser.set_guess(guess)
    guess
  end

  def display_feedback(guess, feedback)
    puts "Guess: #{guess}   Feedback: #{feedback[0]}B, #{feedback[1]}W"
  end

  def solved?(feedback)
    feedback == [4, 0]
  end

  def play
    initialize_players
    @checker.generate_code if @checker.type == "computer"
    @checker.secret_code = get_human_secret if @checker.type == "human"
    game_loop
  end

  def get_human_secret
    puts "Enter your secret code:"
    gets.chomp.chars.map(&:to_i)
  end
end

# Start game
Game.new.play

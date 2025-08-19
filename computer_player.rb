require_relative 'player'

class ComputerPlayer < Player
  attr_reader :possible_set, :attempt

  def initialize(type, role)
    super(type, role)
    @possible_set = [1, 2, 3, 4, 5, 6].repeated_permutation(4).to_a
    @guess = [1, 1, 2, 2]  # Knuth’s suggested first guess
    @attempt = 0
  end

  def prune_set(feedback)
    @possible_set.select! { |code| hit_count(code, @guess) == feedback }
  end

  def next_guess
    best_score = Float::INFINITY
    best_guess = nil
    all_codes = [1, 2, 3, 4, 5, 6].repeated_permutation(4).to_a

    all_codes.each do |g|
      partitions = Hash.new { |h, k| h[k] = [] }

      @possible_set.each do |secret|
        fb = hit_count(secret, g)
        partitions[fb] << secret
      end

      worst_case = partitions.values.map(&:size).max

      # minimax + tie-breaker: prefer guesses in possible_set
      if worst_case < best_score || (worst_case == best_score && @possible_set.include?(g))
        best_score = worst_case
        best_guess = g
      end
    end

    @guess = best_guess
  end

  def make_guess
    @attempt += 1
    return @guess if @attempt == 1

    next_guess
    @guess
  end
end



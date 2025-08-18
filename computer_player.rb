require_relative 'player'

class ComputerPlayer < Player
  attr_reader :possible_set

  def initialize()
    @possible_set = [1, 2, 3, 4, 5, 6].repeated_permutation(4).to_a
  end

  def prune_set(last_guess, feedback)
    @possible_set.each do |item|
      if feedback != hit_count(last_guess, item)
        @possible_set.delete(item)
      end
    end
  end
end
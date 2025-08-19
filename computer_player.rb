require_relative 'player'

class ComputerPlayer < Player
  attr_reader :possible_set, :possible_guess

  def initialize(type, role)
    super(type, role)
    @possible_set = [1, 2, 3, 4, 5, 6].repeated_permutation(4).to_a
  end

  def prune_set(last_guess, feedback)
    @possible_set.each do |item|
      if feedback != hit_count(last_guess, item)
        @possible_set.delete(item)
      end
    end
  end

  def next_guess
    @possible_guess = [1, 2, 3, 4, 5, 6].repeated_permutation(4).to_a
    @partitions = {}
    
    @possible_guess.each do |guess|
      @partition = Hash.new { |h, k| h[k] = [] }
      @possible_set.each do |secret|
        @feedback = self.hit_count(secret, guess)
        
        @partition[@feedback] << secret
      end
      @partitions[guess] = @partition.values.map(&:size).max
      
    end
    @partitions.group_by(&:last).min_by(&:first).last.shift.shift
  end
end

comp = ComputerPlayer.new("computer", "guesser")
puts comp.possible_set.count
comp.prune_set([1, 1, 2, 2], [1, 0])
puts comp.possible_set.count

print comp.next_guess
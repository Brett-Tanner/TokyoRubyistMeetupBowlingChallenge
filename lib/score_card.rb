class ScoreCard
  # Calculate the full score from a bowling score-card.
  #
  # Args:
  #   score_card: String
  #     A space-separated string of 10 frames.
  #
  # Returns: Integer
  #   Representing the score of the game.
  #
  # Possible frame scores:
  #   "X": strike (10 + following 2 rolls, unless 10th frame then 10)
  #   "i/": spare (10 + following roll, unless 10th frame then 10)
  #   "ij": open frame (i+j)
  #   "-": gutter ball(s) (0)
  #
  #   * where i,j are between 1 and 9 and i+j < 10
  #
  # Example input:
  #   "X X X X X X X X X XXX" - the perfect game, scores 300.
  #   "X 7/ 9- X -8 8/ - 72 X X81" has a score of 140.
  #
  # Note:
  #   You may assume all score-cards are valid.
  #   A single frame scoring "-" means two gutter balls were rolled.
  #   A strike or spare in the 10th frame unlocks a bonus roll, but scores 10 only.

  def self.full_score(score_card)
    frames = score_card.split
    previous_roll = 0
    previous_frame = 0

    frames.reverse.reduce do |acc, frame|
      rolls = frame.split(//)
      roll_one = rolls.first
      roll_two = roll_one == 'X' ? nil : rolls.last

      if roll_one == 'X'
        # remember to handle final frame
        previous_frame = [10 + previous_frame, 30].max
        previous_roll = 10
        return previous_frame + acc
      end

      if roll_two == '/'
        current_frame = 10 + previous_roll
        previous_roll = roll_one
        return current_frame + acc
      end

      roll_one_int = parse_roll(roll_one)
      roll_two_int = parse_roll(roll_two)
      frame_total = roll_one_int + roll_two_int + acc

      previous_roll = roll_one_int
      previous_frame = frame_total

      frame_total
    end

    total_score
  end

  def self.parse_roll(roll)
    p roll
    return 0 if roll == '-'

    roll.to_i
  end
end

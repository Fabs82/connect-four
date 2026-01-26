# Gameboard class for a Connect Four game
class Gameboard
  attr_reader :gameboard

  def initialize
    @gameboard = Array.new(7) { Array.new(6) { '_' } }
  end

  def insert_token(column_number, token)
    # check for the first available coumn index, place the token and return its coordinates
    @gameboard[column_number].each_with_index do |value, index|
      if value == '_'
        @gameboard[column_number][index] = token
        return [column_number, index]
      end
    end
    puts 'column full' # print for debugging
    false
  end

  def valid_column?(input)
    # check if the user input is valid
    input.between?(0, 6)
  end

  def space_available?(column_number)
    # check if there's at least one available space in the chose column
    return true if @gameboard[column_number].any? { |value| value == '_' }

    false
  end

  def render_gameboard
    # Transpose and reverse the gameboard for correct display
    transposed = @gameboard.transpose.reverse
    rendered_rows = transposed.map do |line|
      line.join(' ')
    end
    rendered_rows.join("\n")
    rendered_rows << [*1..7].join(' ')
  end
end

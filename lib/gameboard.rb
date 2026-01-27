# Gameboard class for a Connect Four game
class Gameboard
  attr_reader :gameboard

  def initialize
    @gameboard = Array.new(7) { Array.new(6) { '_' } }
  end

  def insert_token(column_number, token)
    # check for the first available column index, place the token and return its coordinates
    @gameboard[column_number].each_with_index do |value, row_number|
      if value == '_'
        @gameboard[column_number][row_number] = token
        return [column_number, row_number]
      end
    end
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

  def check_diagonals(row, column)
    check_first_diagonal(row, column) || check_second_diagonal(row, column)
  end

  def check_first_diagonal(row, column)
    # Check for a diagonal from top-left to bottom-right
    diagonal = []
    i = 0
    while i < 7 && i < 6
      break if row + i >= 6 || (column - i).negative?

      diagonal << @gameboard[column - i][row + i]
      i += 1
    end

    diagonal.each_cons(4) do |four_tokens|
      return true if four_tokens.all? { |token| token == 'X' } || four_tokens.all? { |token| token == 'O' }
    end
    false
  end

  def check_second_diagonal(row, column)
    # Check for a diagonal from bottom-left to top-right
    diagonal = []
    i = 0
    while i < 7 && i < 6
      break if (row - i).negative? || (column - i).negative?

      diagonal << @gameboard[column - i][row - i]
      i += 1
    end
    diagonal.each_cons(4) do |four_tokens|
      return true if four_tokens.all? { |token| token == 'X' } || four_tokens.all? { |token| token == 'O' }
    end
    false
  end

  def check_row(row_number)
    # row_number is coming from the insert_token method as the second element of the returned array.
    row = @gameboard.map { |column| column[row_number] }
    # First I need to map the row to check only the one when the token has been placed
    row.each_cons(4) do |four_tokens|
      # Then I need to check if in the row there are 4 consecutives tokens that are either X or 0
      return true if four_tokens.all? { |token| token == 'X' } || four_tokens.all? { |token| token == 'O' }
    end
    false
  end

  def check_column(column_number)
    # column_number is coming from the insert_token method as the first element of the returned array
    column = @gameboard[column_number]
    column.each_cons(4) do |four_tokens|
      return true if four_tokens.all? { |token| token == 'X' } || four_tokens.all? { |token| token == 'O' }
    end
    false
  end

  def draw
    @gameboard.all? { |row| row.none? { |cell| cell == '_' } }
  end

  def render_gameboard
    # Transpose and reverse the gameboard for correct display
    transposed = @gameboard.transpose.reverse
    rendered_rows = transposed.map { |line| line.join(' ') }
    rendered_rows.join("\n")
    rendered_rows << [*1..7].join(' ')
    puts rendered_rows
  end
end

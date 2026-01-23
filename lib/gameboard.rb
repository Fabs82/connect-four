class Gameboard
  attr_reader :gameboard

  def initialize
    @gameboard = Array.new(7) { Array.new(6) { '_' } }
  end

  def insert_token(column_number, token)
    @gameboard[column_number].each_with_index do |item, index|
      return @gameboard[column_number][index] = token if item == '_'
    end
    puts 'column full' # debug
    false
  end

  def render_gameboard
    transposed = @gameboard.transpose.reverse
    rendered_rows = transposed.map do |line|
      line.join(' ')
    end
    puts rendered_rows.join("\n")
  end
end

gameboard = Gameboard.new
gameboard.insert_token(2, 'X')
gameboard.insert_token(2, 'O')
gameboard.insert_token(6, 'X')
gameboard.render_gameboard

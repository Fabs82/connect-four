# Player class for a Connect Four game
class Player
  attr_reader :token, :name

  def initialize(name, token)
    @name = name
    @token = token
  end

  def choose_column
    puts 'Please choose a column number between 1 and 7'
    gets.chomp.to_i - 1
  end
end

player = Player.new('one', 'X')

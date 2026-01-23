class Player
  def initialize(name, token)
    @name = name
    @token = token
  end

  def choose_column
    puts 'Please choose a column number between 1 and 7'
    gets.chomp.to_i - 1
  end
end

player_one = Player.new('Player One', 'red')

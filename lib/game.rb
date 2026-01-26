require_relative 'gameboard'
require_relative 'player'

# Class Game for the Connect Four
class Game
  attr_reader :gameboard, :player

  def initialize
    @player_one = Player.new('PLAYER ONE', 'X')
    @player_two = Player.new('PLAYER TWO', 'O')
    @gameboard = Gameboard.new
  end
end

game = Game.new

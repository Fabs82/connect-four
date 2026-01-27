require_relative 'gameboard'
require_relative 'player'

# Class Game for the Connect Four
class Game
  attr_reader :gameboard, :player

  def initialize
    @player_one = Player.new('PLAYER ONE', 'X')
    @player_two = Player.new('PLAYER TWO', 'O')
    @players = [@player_one, @player_two]
    @gameboard = Gameboard.new
  end

  def game_loop
    game_is_on = true
    player_position = 0
    turn_number = 1
    while game_is_on
      # define the first player
      current_player = @players[player_position % 2]
      puts "\nTURN #{turn_number} - #{current_player.name}"
      # curent player chooses the column
      column = current_player.choose_column
      # gameboard checks if the column exists and there is an avauilable space
      column = current_player.choose_column until @gameboard.valid_column?(column) && @gameboard.space_available?(column)
      # gameboard insert token. Assign the position coordinates
      column, row = @gameboard.insert_token(column, current_player.token)
      puts 'token entered'
      @gameboard.render_gameboard
      # check if there are four consecutive tokens of the same player in a row/column or diagonals
      if @gameboard.check_row(row) || @gameboard.check_column(column) || @gameboard.check_diagonals(row, column)
        puts "#{current_player.name} WINS!"
        game_is_on = false
        # check if the gameboard is full
      elsif @gameboard.draw
        puts "It's a draw"
        game_is_on = false
      end
      # switch to the second player
      player_position += 1
      turn_number += 1
    end
  end
end

game = Game.new

game.game_loop

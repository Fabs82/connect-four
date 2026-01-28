require_relative 'gameboard'
require_relative 'player'

# Class Game for the Connect Four
class Game
  attr_reader :gameboard, :player

  def initialize
    # initialize the game with 2 players and a gameboard
    @player_one = Player.new('PLAYER ONE', 'X')
    @player_two = Player.new('PLAYER TWO', 'O')
    @gameboard = Gameboard.new
  end

  def play
    game_loop
    while play_again? == 'y'
      @gameboard = Gameboard.new
      game_loop
    end
    puts 'Thanks for playing!'
  end

  def play_again?
    puts "\nWould you like to play again? (y/n): "
    answer = gets.chomp.downcase
    until %w[y n].include?(answer)
      puts "\nPlease enter 'y' or 'n'"
      answer = gets.chomp.downcase
    end
    answer
  end

  def game_loop
    players = [@player_one, @player_two]
    game_is_on = true
    player_position = 0
    turn_number = 1
    while game_is_on
      # define the first player
      current_player = players[player_position % 2]
      puts "\nTURN #{turn_number} - #{current_player.name}"
      # curent player chooses the column
      column = current_player.choose_column
      # gameboard checks if the column exists and there is an available space. Else prompts the plaayer again
      column = current_player.choose_column until @gameboard.valid_column?(column) && @gameboard.space_available?(column)
      # gameboard insert token. Assign the position coordinates to be used in the check methods
      column, row = @gameboard.insert_token(column, current_player.token)
      puts 'token entered'
      # draw the gameboard for visual feedback
      @gameboard.render_gameboard
      # check if there are four consecutive tokens of the same player in a row/column or diagonals
      if @gameboard.check_row(row, current_player.token) ||
         @gameboard.check_column(column, current_player.token) ||
         @gameboard.check_diagonals(column, row)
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

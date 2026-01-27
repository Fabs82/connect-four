require './lib/game'

describe Game do
  subject(:game) { Game.new }

  describe '#initialize' do
    it 'creates two instances of player' do
      expect(game.instance_variable_get(:@player_one)).to be_an_instance_of(Player)
      expect(game.instance_variable_get(:@player_two)).to be_an_instance_of(Player)
    end
    it 'creates one instance of gameboard' do
      expect(game.instance_variable_get(:@gameboard)).to be_an_instance_of(Gameboard)
    end
  end
end

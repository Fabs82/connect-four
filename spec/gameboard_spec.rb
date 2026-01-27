require './lib/gameboard'

describe Gameboard do
  subject(:game) { Gameboard.new }

  describe '#initialize' do
    it 'creates a 7x6 grid' do
      expect(game.gameboard).to be_an_instance_of(Array)
      expect(game.gameboard.length).to eq(7)
      expect(game.gameboard[0].length).to eq(6)
    end
  end

  describe '#insert_token' do
    it 'inserts the token in the first free index of a given colum' do
      game.insert_token(2, 'X')
      expect(game.gameboard[2][0]).to eq('X')
    end

    it 'returns the row and column of the inserted token as an array' do
      expect(game.insert_token(2, 'X')).to eq([2, 0])
    end
  end

  describe '#valid_column?' do
    context 'input is valid' do
      it 'returns true if 0-6' do
        expect(game.valid_column?(0)).to be true
        expect(game.valid_column?(3)).to be true
        expect(game.valid_column?(6)).to be true
      end
    end

    context 'input is not valid' do
      it 'returns false for negative numbers' do
        expect(game.valid_column?(-1)).to be false
      end

      it 'returns false for numbers greater than 6' do
        expect(game.valid_column?(7)).to be false
      end
    end
  end
  describe '#space_available?' do
    it 'checks if the column as an available space/underscore' do
      expect(game.space_available?(1)).to be true
    end
  end

  describe '#check_column' do
    it 'returns true if 4 same tokens in a column' do
      expect(game.check_column(3)).to be false
      game.insert_token(3, 'X')
      game.insert_token(3, 'X')
      game.insert_token(3, 'X')
      game.insert_token(3, 'X')
      expect(game.check_column(3)).to be true
    end
  end

  describe 'check_row' do
    it 'returns true if 4 same tokens in a row' do
      expect(game.check_row(0)).to be false
      game.insert_token(1, 'X')
      game.insert_token(2, 'X')
      game.insert_token(3, 'X')
      game.insert_token(4, 'X')
      expect(game.check_row(0)).to be true
    end
  end
end

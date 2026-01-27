# Connect Four

A command-line implementation of the classic Connect Four game in Ruby.

## Overview

This project is a two-player Connect Four game where players take turns dropping tokens into a 7-column, 6-row board. The first player to get four tokens in a row—horizontally, vertically, or diagonally—wins the game. The game also detects when the board is full, resulting in a draw.

## Features

- **Two-Player Gameplay**: Player One (X) and Player Two (O) alternate turns
- **Input Validation**: Ensures players enter valid column numbers (1-7)
- **Win Detection**: Checks for four consecutive tokens in:
  - Rows
  - Columns
  - Diagonals (both directions)
- **Draw Detection**: Recognizes when the board is completely full
- **Board Rendering**: Visual display of the current game state
- **Comprehensive Testing**: RSpec test suite for game logic

## Installation

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/connect-four.git
   cd connect-four
   ```

2. Install dependencies:
   ```bash
   bundle install
   ```

## How to Play

Run the game with:
```bash
ruby main.rb
```

During each turn:
1. The current player is prompted to enter a column number (1-7)
2. Enter a valid column number where you want to drop your token
3. Your token will fall to the lowest available position in that column
4. The board is displayed after each move
5. The game continues until someone wins or the board is full

**Winning**: Get four of your tokens in a row (horizontal, vertical, or diagonal)

## Project Structure

```
connect-four/
├── main.rb              # Entry point for the game
├── lib/
│   ├── game.rb         # Main game logic and game loop
│   ├── gameboard.rb    # Board management and win condition checks
│   └── player.rb       # Player class with input handling
├── spec/
│   ├── game_spec.rb           # Tests for game logic
│   ├── gameboard_spec.rb       # Tests for board functionality
│   └── spec_helper.rb          # Test configuration
├── Gemfile             # Ruby dependencies
└── README.md           # This file
```

## Running Tests

Run the test suite with:
```bash
rspec
```

Or with verbose output:
```bash
rspec -v
```

## Classes

- **Game**: Manages the game loop, player turns, and win/draw conditions
- **Gameboard**: Handles board state, token placement, and win detection logic
- **Player**: Represents a player and handles column selection input

## Dependencies

- Ruby (version 2.7+)
- RSpec (for testing)

See `Gemfile` for complete dependency information.

Created as a Ruby learning project for the Connect Four game implementation.
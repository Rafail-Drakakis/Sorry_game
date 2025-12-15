# Sorry! Game

A Java implementation of the classic Sorry! board game, developed as a project for an Object-Oriented Programming course. This project demonstrates the Model-View-Controller (MVC) architectural pattern and object-oriented design principles.

## Overview

Sorry! is a board game where players move their pawns around the board based on cards drawn from a deck. The goal is to be the first player to get both of their pawns from the start position to their home square.

## Features

- **2-4 Player Support**: Play with 2, 3, or 4 players
- **Graphical User Interface**: Built with Java Swing, featuring a visual game board with pawns, cards, and game elements
- **Card-Based Movement**: Players draw cards that determine how they can move their pawns
- **Special Squares**: 
  - Slide squares that send opponents' pawns back to start
  - Safety zones where pawns cannot be bumped
  - Home squares as the final destination
- **Save/Load Game**: Save your game progress and resume later
- **Turn Management**: Automatic turn rotation and game state tracking

## Requirements

- **Java Development Kit (JDK)**: Version 8 or higher
- **Operating System**: Linux, macOS, or Windows

## Project Structure

```
Sorry_game/
├── src/
│   ├── controller/          # Controller class (MVC pattern)
│   ├── model/               # Game logic and data models
│   │   ├── Board/          # Game board implementation
│   │   ├── Card/           # Card types and behaviors
│   │   ├── CardsDeck/      # Deck management
│   │   ├── Color/          # Player color definitions
│   │   ├── Pawn/           # Pawn movement and state
│   │   ├── Player/         # Player management
│   │   └── Square/         # Different square types
│   ├── view/               # GUI components (MVC pattern)
│   └── GameDimensions/     # Board layout and dimensions
├── images/                  # Game assets (cards, pawns, board)
├── out/                     # Compiled Java classes
└── run.sh                   # Bash script to run the game
```

## Architecture

This project follows the **MVC (Model-View-Controller)** architectural pattern:

- **Model**: Contains all game logic, including the board, cards, pawns, and players
- **View**: Handles the graphical user interface using Java Swing
- **Controller**: Manages interactions between the model and view, handles game flow

## How to Run

### Option 1: Using the provided script (Recommended)

```bash
cd /home/rafail/Downloads/Sorry_game
chmod +x run.sh
./run.sh
```

### Option 2: Direct Java command

```bash
cd /home/rafail/Downloads/Sorry_game
java -cp out/production/MVC view.View
```

### Option 3: Compile and run from source

If you need to recompile the project:

```bash
cd /home/rafail/Downloads/Sorry_game

# Compile all Java source files
javac -d out/production/MVC -sourcepath src src/view/View.java src/controller/Controller.java src/model/**/*.java src/GameDimensions/GameDim.java

# Run the application
java -cp out/production/MVC view.View
```

## How to Play

1. **Start the Game**: Run the application and select the number of players (2, 3, or 4)
2. **Your Turn**: 
   - A card is automatically drawn and displayed
   - Click on one of your two pawn buttons to move that pawn based on the card
   - Or click "Fold" to pass your turn without moving
3. **Card Types**:
   - **Number Cards (1, 2, 3, 4, 5, 7, 8, 10, 11, 12)**: Move your pawn forward by the number shown
   - **Sorry Card**: Bump an opponent's pawn back to start and take their place
4. **Winning**: Be the first player to get both pawns to your home square!

## Game Features

### Menu Options

- **New Game**: Start a fresh game
- **Open Saved Game**: Load a previously saved game
- **Save Game**: Save your current game progress
- **Exit**: Quit the application

### Board Elements

- **Start Squares**: Where pawns begin
- **Slide Squares**: Colored slides that send opponents' pawns back to start
- **Safety Zones**: Protected paths where pawns cannot be bumped
- **Home Squares**: Final destination for each player's pawns

## Technologies Used

- **Java**: Core programming language
- **Java Swing**: GUI framework for the graphical interface
- **Object-Oriented Programming**: Classes, inheritance, polymorphism, encapsulation
- **Design Patterns**: MVC (Model-View-Controller) architecture

## Course Context

This project was developed as part of an Object-Oriented Programming course, demonstrating:

- Object-oriented design principles
- MVC architectural pattern
- GUI development with Java Swing
- File I/O for game state persistence
- Event-driven programming
- Class hierarchies and inheritance

## Notes

- The game must be run from the project root directory (`Sorry_game/`) as it uses relative paths for image resources
- Ensure all image files in the `images/` directory are present for the game to display correctly
- Saved game files are stored using Java serialization

## License

This project was created for educational purposes as part of a university course.


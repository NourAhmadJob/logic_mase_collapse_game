import 'dart:io';
import 'base_logic_game_structure/game_app.dart';
import 'base_logic_game_structure/game_states.dart';
import 'base_logic_game_structure/location.dart';
import 'enums/states_game_enum.dart';
import 'helpers/prints.dart';

void main() {
  final initialBoard = [
    [StatesGameEnum.start, StatesGameEnum.empty, StatesGameEnum.empty, StatesGameEnum.wall],
    [StatesGameEnum.wall,  StatesGameEnum.squareRequiredPassingTwice, StatesGameEnum.key,   StatesGameEnum.empty],
    [StatesGameEnum.empty, StatesGameEnum.empty, StatesGameEnum.lock,  StatesGameEnum.wall],
    [StatesGameEnum.empty, StatesGameEnum.wall,  StatesGameEnum.empty, StatesGameEnum.goal],
  ];

  Location startLocation = Location(0, 0);
  for (int i = 0; i < initialBoard.length; i++) {
    for (int j = 0; j < initialBoard[i].length; j++) {
      if (initialBoard[i][j] == StatesGameEnum.start) {
        startLocation = Location(i, j);
        break;
      }
    }
  }

  final initialState = GameState(board: initialBoard, playerLocation: startLocation);
  final game = GameApp(initialState);

  printBlue("Start App : Logic Maze Collapse!");
  print("==============================");
  printBlue("P: Player, G: Goal, S: Start, .: Empty, #: Wall, K: Key, L: Lock, B: squareRequiredPassingTwice (2 hits)");

  game.startPlayingGame();
}

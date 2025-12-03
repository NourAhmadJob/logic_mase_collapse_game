import 'dart:io';

import '../helpers/prints.dart';
import 'game_states.dart';

class GameApp {
  GameState currentState;

  GameApp(this.currentState);

  void startPlayingGame() {
    while (true) {
      printWarning("\nCurrent Board State:");
      print(currentState);

      if (currentState.isWin()) {
        printGreen("\nCongratulations! You reached the goal! (WIN)");
        break;
      }
      if (!currentState.canMove()) {
        printRed("\nGame Over! No more possible moves. (LOSS)");
        break;
      }

      stdout.write("Enter some of these key to move (w=up, s=down, a=left, d=right): ");
      final input = stdin.readLineSync()?.toLowerCase() ?? '';

      if (input.isEmpty || !['w', 's', 'a', 'd'].contains(input)) {
        printRed("Invalid input. Please use w, s, a, or d.");
        continue;
      }

      final newState = currentState.move(input);

      if (newState == null) {
        printRed("Move is not possible!");
      } else {
        printBlue('================ here will changed the state of board ============');
        currentState = newState;
      }
    }
  }
}
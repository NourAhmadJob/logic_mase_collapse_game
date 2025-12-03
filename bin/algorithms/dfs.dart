import 'dart:collection';
import '../base_logic_game_structure/game_states.dart';
import '../helpers/prints.dart';

class DFSAlgorithms {
  int nodesExplored = 0;
  List<GameState> path = [];

  bool solve(GameState initialState) {
    nodesExplored = 0;
    path = [];

    final stack = <GameState>[];
    
    final visited = HashSet<GameState>();
    
    final parent = <GameState, GameState>{};

    stack.add(initialState);
    visited.add(initialState);

    printBlue("\n========== DFS Algorithm Started ==========");
    printWarning("Initial State:");
    print(initialState);

    while (stack.isNotEmpty) {
      final currentState = stack.removeLast();
      nodesExplored++;

      printGreen("\nExploring Node #$nodesExplored:");
      print(currentState);

      if (currentState.isWin()) {
        printGreen("\n✓ Goal Found! Reconstructing path...");
        reBuildPath(initialState, currentState, parent);
        return true;
      }

      final nextStates = currentState.canGoToNextStates();
      
      printWarning("Possible next states: ${nextStates.length}");

      for (final nextState in nextStates) {
        if (!visited.contains(nextState)) {
          visited.add(nextState);
          stack.add(nextState);
          parent[nextState] = currentState;
          print("  → Added new state to stack");
        } else {
          print("  → State already visited (skipped)");
        }
      }

      printWarning("Stack size: ${stack.length}");
    }

    printRed("\n✗ No solution found!");
    printWarning("Total nodes explored: $nodesExplored");
    return false;
  }

  void reBuildPath(
      GameState start, GameState goal, Map<GameState, GameState> parent) {
    path = [];
    GameState? current = goal;

    while (current != null) {
      path.insert(0, current);
      current = parent[current];
    }

    printBlue("\n========== Solution Found ==========");
    printGreen("Path length: ${path.length} steps");
    printGreen("Nodes explored: $nodesExplored");
    printBlue("=====================================\n");

    printWarning("Solution Path:");
    for (int i = 0; i < path.length; i++) {
      printBlue("\n--- Step ${i + 1} ---");
      print(path[i]);
    }
  }

  List<GameState> getSolutionPath() {
    return path;
  }

  int getNodesExplored() {
    return nodesExplored;
  }
}

void runDFS(GameState initialState) {
  final solver = DFSAlgorithms();
  final found = solver.solve(initialState);

  if (found) {
    printGreen("\n✓ DFS successfully found a solution!");
    printWarning("Statistics:");
    print("  - Path length: ${solver.getSolutionPath().length} steps");
    print("  - Nodes explored: ${solver.getNodesExplored()}");
  } else {
    printRed("\n✗ DFS could not find a solution.");
    print("  - Nodes explored: ${solver.getNodesExplored()}");
  }
}


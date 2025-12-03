import 'dart:collection';
import '../base_logic_game_structure/game_states.dart';
import '../helpers/prints.dart';

class BFSAlgorithms {
  int nodesExplored = 0;
  List<GameState> path = [];


  bool solve(GameState initialState) {
    nodesExplored = 0;
    path = [];

    final queue = Queue<GameState>();
    
    final visited = HashSet<GameState>();
    
    final parent = <GameState, GameState>{};

    queue.add(initialState);
    visited.add(initialState);

    printBlue("\n========== BFS Algorithm Started ==========");
    printWarning("Initial State:");
    print(initialState);

    while (queue.isNotEmpty) {
      final currentState = queue.removeFirst();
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
          queue.add(nextState);
          parent[nextState] = currentState;
          print("  → Added new state to queue");
        } else {
          print("  → State already visited (skipped)");
        }
      }

      printWarning("Queue size: ${queue.length}");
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

void runBFS(GameState initialState) {
  final solver = BFSAlgorithms();
  final found = solver.solve(initialState);

  if (found) {
    printGreen("\n✓ BFS successfully found a solution!");
    printWarning("Statistics:");
    print("  - Path length: ${solver.getSolutionPath().length} steps");
    print("  - Nodes explored: ${solver.getNodesExplored()}");
  } else {
    printRed("\n✗ BFS could not find a solution.");
    print("  - Nodes explored: ${solver.getNodesExplored()}");
  }
}


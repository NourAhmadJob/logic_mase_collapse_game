import 'dart:io';
import 'algorithms/dfs.dart';
import 'algorithms/bfs.dart';
import 'base_logic_game_structure/game_app.dart';
import 'base_logic_game_structure/game_states.dart';
import 'base_logic_game_structure/location.dart';
import 'enums/states_game_enum.dart';
import 'helpers/prints.dart';

void main() {
  printBlue("╔════════════════════════════════════════════════════════╗");
  printBlue("║        Logic Maze Collapse Game                      ║");
  printBlue("╚════════════════════════════════════════════════════════╝\n");

  printWarning("Game Legend:");
  printWarning("  P: Player");
  printWarning("  G: Goal");
  printWarning("  S: Start");
  printWarning("  .: Empty");
  printWarning("  #: Wall");
  printWarning("  K: Key");
  printWarning("  L: Lock");
  printWarning("  B: Bridge (Pass Twice)\n");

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

  final initialState = GameState(
    board: initialBoard,
    playerLocation: startLocation,
  );

  printWarning("\nInitial Board State:");
  print(initialState);

  printBlue("═" * 56);
  printGreen("Choose Mode:");
  printBlue("═" * 56);
  print("1. Play Manually (w/a/s/d)");
  print("2. Solve with DFS (Depth-First Search)");
  print("3. Solve with BFS (Breadth-First Search)");
  print("4. Compare DFS vs BFS");
  print("5. Exit");
  printBlue("═" * 56);

  stdout.write("\nEnter your choice (1-5): ");
  final choice = stdin.readLineSync()?.trim() ?? '';

  switch (choice) {
    case '1':
      playTheGameManually(initialState);
      break;
    case '2':
      solveTheGameUsingDFS(initialState);
      break;
    case '3':
      solveTheGameUsingBFS(initialState);
      break;
    case '4':
      compareBFSandDFS(initialState);
      break;
    case '5':
      printGreen("\nGoodbye!");
      break;
    default:
      printRed("\nInvalid choice!");
  }
}

void playTheGameManually(GameState initialState) {
  printBlue("\n═" * 56);
  printGreen("Manual Play Mode");
  printBlue("═" * 56);
  printWarning("Controls: w=up, s=down, a=left, d=right\n");

  final game = GameApp(initialState);
  game.startPlayingGame();
}

void solveTheGameUsingDFS(GameState initialState) {
  printBlue("\n═" * 56);
  printGreen("Solving with DFS (Depth-First Search)");
  printBlue("═" * 56 + "\n");

  final solver = DFSAlgorithms();
  final startTime = DateTime.now();
  final found = solver.solve(initialState);
  final endTime = DateTime.now();
  final duration = endTime.difference(startTime);

  if (found) {
    printBlue("\n╔════════════════════════════════════════════════════════╗");
    printGreen("║  ✓ Solution Found!                                    ║");
    printBlue("╚════════════════════════════════════════════════════════╝\n");

    printWarning("Statistics:");
    print("  • Path Length: ${solver.getSolutionPath().length} steps");
    print("  • Nodes Explored: ${solver.getNodesExplored()} nodes");
    print("  • Time Taken: ${duration.inMilliseconds} ms");

    printWarning("\n⚠ Note: DFS may not find the shortest path.\n");
  } else {
    printRed("\n✗ No solution found!");
  }
}

void solveTheGameUsingBFS(GameState initialState) {
  printBlue("\n═" * 56);
  printGreen("Solving with BFS (Breadth-First Search)");
  printBlue("═" * 56 + "\n");

  final solver = BFSAlgorithms();
  final startTime = DateTime.now();
  final found = solver.solve(initialState);
  final endTime = DateTime.now();
  final duration = endTime.difference(startTime);

  if (found) {
    printBlue("\n╔════════════════════════════════════════════════════════╗");
    printGreen("║  ✓ Optimal Solution Found!                            ║");
    printBlue("╚════════════════════════════════════════════════════════╝\n");

    printWarning("Statistics:");
    print("  • Path Length: ${solver.getSolutionPath().length} steps");
    print("  • Nodes Explored: ${solver.getNodesExplored()} nodes");
    print("  • Time Taken: ${duration.inMilliseconds} ms");

    printGreen("\n✓ Note: BFS guarantees the shortest path!\n");
  } else {
    printRed("\n✗ No solution found!");
  }
}

void compareBFSandDFS(GameState initialState) {
  printBlue("\n╔════════════════════════════════════════════════════════╗");
  printBlue("║     Comparing DFS vs BFS                               ║");
  printBlue("╚════════════════════════════════════════════════════════╝\n");

  printGreen("Running DFS...");
  final dfsSolver = DFSAlgorithms();
  final dfsStart = DateTime.now();
  final dfsFound = dfsSolver.solve(initialState);
  final dfsEnd = DateTime.now();
  final dfsDuration = dfsEnd.difference(dfsStart);

  printGreen("\nRunning BFS...");
  final bfsSolver = BFSAlgorithms();
  final bfsStart = DateTime.now();
  final bfsFound = bfsSolver.solve(initialState);
  final bfsEnd = DateTime.now();
  final bfsDuration = bfsEnd.difference(bfsStart);

  printBlue("\n╔════════════════════════════════════════════════════════╗");
  printBlue("║              Comparison Results                        ║");
  printBlue("╚════════════════════════════════════════════════════════╝\n");

  print("┌──────────────────────┬──────────────┬──────────────┐");
  print("│ Metric               │ DFS          │ BFS          │");
  print("├──────────────────────┼──────────────┼──────────────┤");
  print("│ Solution Found?      │ ${dfsFound ? '✓ Yes' : '✗ No '}        │ ${bfsFound ? '✓ Yes' : '✗ No '}        │");
  print("├──────────────────────┼──────────────┼──────────────┤");
  print("│ Path Length          │ ${_padNum(dfsSolver.getSolutionPath().length, 2)} steps     │ ${_padNum(bfsSolver.getSolutionPath().length, 2)} steps     │");
  print("├──────────────────────┼──────────────┼──────────────┤");
  print("│ Nodes Explored       │ ${_padNum(dfsSolver.getNodesExplored(), 2)} nodes     │ ${_padNum(bfsSolver.getNodesExplored(), 2)} nodes     │");
  print("├──────────────────────┼──────────────┼──────────────┤");
  print("│ Time (ms)            │ ${_padNum(dfsDuration.inMilliseconds, 2)} ms        │ ${_padNum(bfsDuration.inMilliseconds, 2)} ms        │");
  print("└──────────────────────┴──────────────┴──────────────┘");

  if (dfsFound && bfsFound) {
    printBlue("\n╔════════════════════════════════════════════════════════╗");
    printBlue("║                Analysis                                ║");
    printBlue("╚════════════════════════════════════════════════════════╝\n");

    final dfsPath = dfsSolver.getSolutionPath().length;
    final bfsPath = bfsSolver.getSolutionPath().length;

    if (bfsPath < dfsPath) {
      printGreen("✓ BFS found a shorter path!");
      printWarning("\nReason: BFS always finds optimal (shortest) path");
    } else if (bfsPath == dfsPath) {
      printGreen("✓ Both found paths of equal length!");
    }

    printWarning("\n📊 Key Differences:");
    printBlue("─" * 56);
    print("\nDFS (Depth-First Search):");
    print("  ✓ Faster (fewer nodes)");
    print("  ✓ Less memory");
    print("  ✗ May not find shortest path");
    print("  • Uses Stack (LIFO)");

    print("\nBFS (Breadth-First Search):");
    print("  ✓ Optimal (shortest path)");
    print("  ✓ Complete");
    print("  ✗ Slower (more nodes)");
    print("  • Uses Queue (FIFO)");
  }

  printBlue("\n" + "═" * 56);
  printGreen("Comparison completed!");
  printBlue("═" * 56 + "\n");
}

String _padNum(int num, int width) {
  return num.toString().padLeft(width, ' ');
}


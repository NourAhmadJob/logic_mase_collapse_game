import '../enums/states_game_enum.dart';
import 'location.dart';

class GameState {
  final List<List<StatesGameEnum>> board;
  final Location playerLocation;
  final Set<String> collectedKeys;

  GameState({
    required this.board,
    required this.playerLocation,
    this.collectedKeys = const {},
  });

  bool isWin() {
    return board[playerLocation.row][playerLocation.column] ==
        StatesGameEnum.goal;
  }

  bool canMove() {
    return canGoToNextStates().isNotEmpty;
  }

  bool canMovePlayerToLocationAfterInputKey(Location newLocation) {
    if (newLocation.row < 0 ||
        newLocation.row >= board.length ||
        newLocation.column < 0 ||
        newLocation.column >= board[0].length) {
      return false;
    }

    final tile = board[newLocation.row][newLocation.column];
    switch (tile) {
      case StatesGameEnum.wall:
        return false;
      case StatesGameEnum.lock:
        return collectedKeys.contains('default_key');
      default:
        return true;
    }
  }

  GameState? move(String keys) {
    int changeRow = 0, changeColumn = 0;
    switch (keys.toLowerCase()) {
      case 'w':
        changeRow = -1;
        break;
      case 's':
        changeRow = 1;
        break;
      case 'a':
        changeColumn = -1;
        break;
      case 'd':
        changeColumn = 1;
        break;
      default:
        return null;
    }

    final newLocation = Location(
        playerLocation.row + changeRow, playerLocation.column + changeColumn);

    if (!canMovePlayerToLocationAfterInputKey(newLocation)) {
      return null;
    }

    final newBoard =
        board.map((row) => List<StatesGameEnum>.from(row)).toList();
    final newCollectedKeys = Set<String>.from(collectedKeys);

    final currentTile = newBoard[playerLocation.row][playerLocation.column];

    if (currentTile == StatesGameEnum.squareRequiredPassingTwice) {
      newBoard[playerLocation.row][playerLocation.column] =
          StatesGameEnum.empty;
    } else if (currentTile != StatesGameEnum.start) {
      newBoard[playerLocation.row][playerLocation.column] = StatesGameEnum.wall;
    }

    final nextTitle = newBoard[newLocation.row][newLocation.column];
    if (nextTitle == StatesGameEnum.key) {
      newCollectedKeys.add('default_key');
    }

    return GameState(
      board: newBoard,
      playerLocation: newLocation,
      collectedKeys: newCollectedKeys,
    );
  }

  List<GameState> canGoToNextStates() {
    final canStates = <GameState>[];
    const keyToGoNextState = ['w', 's', 'a', 'd'];

    for (final dir in keyToGoNextState) {
      final newState = move(dir);
      if (newState != null) {
        canStates.add(newState);
      }
    }
    return canStates;
  }


  @override
  String toString() {
    final buffer = StringBuffer();
    for (int i = 0; i < board.length; i++) {
      String rowKey = '';
      for (int j = 0; j < board[i].length; j++) {
        if (i == playerLocation.row && j == playerLocation.column) {
          rowKey += ' P ';
        } else {
          switch (board[i][j]) {
            case StatesGameEnum.empty:
              rowKey += ' . ';
              break;
            case StatesGameEnum.wall:
              rowKey += ' # ';
              break;
            case StatesGameEnum.start:
              rowKey += ' S ';
              break;
            case StatesGameEnum.goal:
              rowKey += ' G ';
              break;
            case StatesGameEnum.key:
              rowKey += ' K ';
              break;
            case StatesGameEnum.lock:
              rowKey += ' L ';
              break;
            case StatesGameEnum.squareRequiredPassingTwice:
              rowKey += ' B ';
              break;
          }
        }
      }
      buffer.writeln(rowKey);
    }
    buffer.writeln(
        "Keys: ${collectedKeys.isEmpty ? 'None' : collectedKeys.join(', ')}");
    return buffer.toString();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! GameState) return false;

    if (playerLocation != other.playerLocation) return false;

    if (collectedKeys.length != other.collectedKeys.length) return false;
    if (!collectedKeys.containsAll(other.collectedKeys)) return false;

    if (board.length != other.board.length) return false;
    if (board.isEmpty || other.board.isEmpty) {
      return board.isEmpty && other.board.isEmpty;
    }
    if (board[0].length != other.board[0].length) return false;

    for (int i = 0; i < board.length; i++) {
      for (int j = 0; j < board[i].length; j++) {
        if (board[i][j] != other.board[i][j]) return false;
      }
    }

    return true;
  }

  @override
  int get hashCode {
    int hash = playerLocation.hashCode;
    
    for (int i = 0; i < board.length; i++) {
      for (int j = 0; j < board[i].length; j++) {
        hash ^= board[i][j].hashCode * (i * 31 + j);
      }
    }
    
    for (final key in collectedKeys) {
      hash ^= key.hashCode;
    }
    
    return hash;
  }
}

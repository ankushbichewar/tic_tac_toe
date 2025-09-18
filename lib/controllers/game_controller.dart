import '../models/game_state.dart';

class GameController {
  final GameState _gameState;

  GameController(this._gameState);

  void makeMove(int row, int col) => _gameState.makeMove(row, col);
  void resetGame() => _gameState.resetGame();
  void resetStats() => _gameState.resetStats();

  GameState get state => _gameState;
}

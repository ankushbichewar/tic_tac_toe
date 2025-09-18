import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';

class BoardCell extends StatelessWidget {
  final int row;
  final int col;

  const BoardCell({super.key, required this.row, required this.col});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);

    final isWinningCell = gameState.winningLine.any((p) => p[0] == row && p[1] == col);

    return GestureDetector(
      onTap: () => gameState.makeMove(row, col),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white24, width: 2),
          color: isWinningCell ? Colors.white.withOpacity(0.1) : Colors.black26,
        ),
        child: Center(
          child: Text(
            gameState.board[row][col],
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: gameState.board[row][col] == 'X'
                  ? const Color(0xFF00D1FF)
                  : gameState.board[row][col] == 'O'
                      ? const Color(0xFFFF2A6D)
                      : Colors.transparent,
              shadows: [
                Shadow(
                  color: gameState.board[row][col] == 'X'
                      ? const Color(0xFF00D1FF)
                      : gameState.board[row][col] == 'O'
                          ? const Color(0xFFFF2A6D)
                          : Colors.transparent,
                  blurRadius: 30,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

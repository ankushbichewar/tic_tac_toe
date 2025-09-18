import 'package:flutter/material.dart';
import 'dart:async';

class GameState with ChangeNotifier {
  List<List<String>> board = List.generate(3, (_) => List.filled(3, ''));
  String currentPlayer = 'X';
  String winner = '';
  List<List<int>> winningLine = [];
  int xWins = 0;
  int oWins = 0;
  int draws = 0;
  bool isGameActive = true;
  bool showParticles = false;

  void makeMove(int row, int col) {
    if (!isGameActive || board[row][col].isNotEmpty) return;

    board[row][col] = currentPlayer;
    checkWinner();

    if (winner.isEmpty) {
      currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
    } else {
      isGameActive = false;
      if (winner == 'X') xWins++;
      if (winner == 'O') oWins++;
      if (winner == 'Draw') draws++;

      if (winner != 'Draw') {
        showParticles = true;
        notifyListeners();
      }

      Future.delayed(const Duration(seconds: 3), () {
        showParticles = false;
        resetGame();
      });
    }

    notifyListeners();
  }

  void checkWinner() {
    for (int i = 0; i < 3; i++) {
      if (board[i][0].isNotEmpty &&
          board[i][0] == board[i][1] &&
          board[i][1] == board[i][2]) {
        winner = board[i][0];
        winningLine = [[i, 0], [i, 1], [i, 2]];
        return;
      }
    }

    for (int i = 0; i < 3; i++) {
      if (board[0][i].isNotEmpty &&
          board[0][i] == board[1][i] &&
          board[1][i] == board[2][i]) {
        winner = board[0][i];
        winningLine = [[0, i], [1, i], [2, i]];
        return;
      }
    }

    if (board[0][0].isNotEmpty &&
        board[0][0] == board[1][1] &&
        board[1][1] == board[2][2]) {
      winner = board[0][0];
      winningLine = [[0, 0], [1, 1], [2, 2]];
      return;
    }

    if (board[0][2].isNotEmpty &&
        board[0][2] == board[1][1] &&
        board[1][1] == board[2][0]) {
      winner = board[0][2];
      winningLine = [[0, 2], [1, 1], [2, 0]];
      return;
    }

    bool isDraw = true;
    for (int i = 0; i < 3; i++) {
      for (int j = 0; j < 3; j++) {
        if (board[i][j].isEmpty) {
          isDraw = false;
          break;
        }
      }
    }

    if (isDraw) {
      winner = 'Draw';
    }
  }

  void resetGame() {
    board = List.generate(3, (_) => List.filled(3, ''));
    currentPlayer = 'X';
    winner = '';
    winningLine = [];
    isGameActive = true;
    showParticles = false;
    notifyListeners();
  }

  void resetStats() {
    xWins = 0;
    oWins = 0;
    draws = 0;
    notifyListeners();
  }
}

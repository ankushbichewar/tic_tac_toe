import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';

class PlayerIndicator extends StatelessWidget {
  const PlayerIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _PlayerBadge(player: 'X', isActive: gameState.currentPlayer == 'X'),
          const SizedBox(width: 40),
          _PlayerBadge(player: 'O', isActive: gameState.currentPlayer == 'O'),
        ],
      ),
    );
  }
}

class _PlayerBadge extends StatelessWidget {
  final String player;
  final bool isActive;

  const _PlayerBadge({required this.player, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final color = player == 'X' ? const Color(0xFF00D1FF) : const Color(0xFFFF2A6D);

    return Column(
      children: [
        Text(
          player,
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: color,
            shadows: [
              Shadow(color: color, blurRadius: isActive ? 30 : 10),
            ],
          ),
        ),
        const SizedBox(height: 8),
        if (isActive)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: color),
            ),
            child: const Text(
              'Your Turn',
              style: TextStyle(fontSize: 12, color: Colors.white),
            ),
          ),
      ],
    );
  }
}

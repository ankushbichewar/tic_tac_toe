import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_state.dart';

class WinnerAnimation extends StatefulWidget {
  const WinnerAnimation({super.key});

  @override
  State<WinnerAnimation> createState() => _WinnerAnimationState();
}

class _WinnerAnimationState extends State<WinnerAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2))
          ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameState>(context);
    final winner = gameState.winner;

    // Pick winner color
    Color winnerColor = winner == "X"
        ? const Color(0xFF00D1FF) // Neon Blue for X
        : const Color(0xFFFF2A6D); // Neon Pink for O

    return Center(
      child: ScaleTransition(
        scale: Tween<double>(begin: 0.8, end: 1.2).animate(
          CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "$winner WINS!",
              style: TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: winnerColor,
                shadows: [
                  Shadow(color: winnerColor, blurRadius: 30),
                  Shadow(color: winnerColor.withOpacity(0.6), blurRadius: 60),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

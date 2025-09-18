import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/game_controller.dart';

class ControlButtons extends StatelessWidget {
  const ControlButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final gameController = Provider.of<GameController>(context, listen: false);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: gameController.resetGame,
          icon: const Icon(Icons.refresh),
          label: const Text("New Game"),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF00D1FF),
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
        const SizedBox(width: 20),
        ElevatedButton.icon(
          onPressed: gameController.resetStats,
          icon: const Icon(Icons.delete),
          label: const Text("Reset Stats"),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF2A6D),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/widgets/control_button.dart';
import 'package:tic_tac_toe/widgets/start_panel.dart';

import '../models/game_state.dart';
import '../widgets/player_indicator.dart';
import '../widgets/board.dart';
import '../widgets/particle_effect.dart';
import '../widgets/winner_animation.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF0F2027),
              Color(0xFF203A43),
              Color(0xFF2C5364),
            ],
          ),
        ),
        child: Stack(
          children: [
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                children: [
                  SizedBox(height: 40),
                  Text(
                    'TIC TAC TOE',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                  SizedBox(height: 20),
                  StatsPanel(),
                  SizedBox(height: 30),
                  PlayerIndicator(),
                  SizedBox(height: 30),
                  Expanded(child: Board()),
                  SizedBox(height: 20),
                  ControlButtons(),
                  SizedBox(height: 20),
                ],
              ),
            ),

            Consumer<GameState>(
              builder: (context, gameState, child) {
                if (!gameState.showParticles) return const SizedBox.shrink();
                return const Positioned.fill(
                  child: IgnorePointer(child: ParticleEffect()),
                );
              },
            ),

            Consumer<GameState>(
              builder: (context, gameState, child) {
                if (gameState.winner.isEmpty || gameState.winner == 'Draw') {
                  return const SizedBox.shrink();
                }
                return const Positioned.fill(
                  child: IgnorePointer(child: WinnerAnimation()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

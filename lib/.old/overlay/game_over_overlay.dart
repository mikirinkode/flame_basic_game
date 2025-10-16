// ✅ Game Over Screen UI
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/main.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameOverOverlay extends StatelessWidget {
  static const String name = "GameOver";
  final VoidCallback onGameRestarted;

  const GameOverOverlay({required this.onGameRestarted, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.5),
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Game Over!",
              style: GoogleFonts.pirataOne(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onGameRestarted,
              child: Text(
                "RESTART",
                style: GoogleFonts.pirataOne(color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

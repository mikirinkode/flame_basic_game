import 'package:flame_basic_game/.old/_bak/simple_tower_defense/main.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MainMenuOverlay extends StatelessWidget {
  static const String name = "MainMenu";

  final VoidCallback onGameStarted;

  const MainMenuOverlay({required this.onGameStarted, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Tower Defense",
            style: GoogleFonts.pirataOne(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: onGameStarted,
            child: Text(
              "START",
              style: GoogleFonts.pirataOne(color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

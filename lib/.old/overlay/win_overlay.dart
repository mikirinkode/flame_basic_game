import 'package:flame_basic_game/.old/_bak/simple_tower_defense/main.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WinOverlay extends StatelessWidget {
  static const name = "WinScreen";

  final VoidCallback onRestart;

  const WinOverlay({required this.onRestart, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.5),
      width: double.infinity,
      height: double.infinity,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "🎉 YOU WIN!",
              style: GoogleFonts.pirataOne(
                fontSize: 30,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onRestart,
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

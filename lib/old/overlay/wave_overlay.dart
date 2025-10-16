import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WaveOverlay extends StatelessWidget {
  static const String name = "Wave";
  final int waveNumber;
  final double screenHeight;
  const WaveOverlay(
      {super.key, required this.waveNumber, required this.screenHeight});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 50,
        ),
        SizedBox(
          width: double.infinity,
          child: Text(
            "Wave",
            style: GoogleFonts.pirataOne(
              fontSize: 28,
              color: const Color.fromARGB(255, 112, 13, 13),
            ),
            textAlign: TextAlign.center,
          ),
        ),Text(
            "$waveNumber",
            style: GoogleFonts.pirataOne(
              fontSize: 36,
              color: const Color.fromARGB(255, 112, 13, 13),
            ),
            textAlign: TextAlign.center,
          ),
      ],
    );
  }
}

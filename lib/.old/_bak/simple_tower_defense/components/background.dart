
// Sky Component (Light Blue)
import 'dart:ui';

import 'package:flame/components.dart';

class Sky extends RectangleComponent {
  Sky()
      : super(
            size: Vector2(800, 400),
            paint: Paint()..color = const Color(0xFF87CEEB)); // Sky blue
}

// Ground Component (Green)
class Ground extends RectangleComponent {
  Ground()
      : super(
          size: Vector2(800, 75), // Ground height = 100
          position: Vector2(0, 325), // Start from y=300 (bottom part of screen)
          paint: Paint()..color = const Color(0xFF228B22), // Green
        );
}

// Dirt Component (Brown) - Fills the rest of the screen
class Dirt extends RectangleComponent {
  Dirt({required double width, required double height})
      : super(
          size: Vector2(height, width),
          position: Vector2(0, 400), // Starts just below the ground
          paint: Paint()..color = const Color(0xFF8B4513), // Brown (like soil)
        );
}
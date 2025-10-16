import 'dart:async';
import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class SkyBackground extends SpriteComponent with HasGameRef {
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('sky.png');
    // size = Vector2(100, 300);
    size = Vector2(screenWidth * 2, screenHeight / 2);

    position = Vector2(screenWidth / 2, screenHeight / 2);
    anchor = Anchor.bottomCenter;
  }
}

class CloudBackground extends SpriteComponent with HasGameRef {
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('cloud.png');
    size = Vector2(screenWidth * 2, screenHeight / 2);

    position = Vector2(screenWidth, screenHeight / 2);
    anchor = Anchor.bottomRight;
  }

  @override
  void update(double dt) {
    super.update(dt);
  }
}

class MountainBackground extends SpriteComponent with HasGameRef {
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('mountain.png');
    size = Vector2(screenWidth * 2, screenHeight / 2);

    position = Vector2(screenWidth / 2, screenHeight / 2);
    anchor = Anchor.bottomCenter;
  }
}

class DirtTiles extends Component with HasGameRef {
  final double tileSize = 16; // Tile size (16x16)

  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    final tileCount = (screenWidth / tileSize).ceil(); // How many tiles fit

    for (int i = 0; i < tileCount; i++) {
      if (i % 5 == 0 || i%13 == 0) {
        add(SpriteComponent()
          ..sprite = await Sprite.load('dirt.png')
          ..size = Vector2(tileSize, tileSize)
          ..position =
              Vector2(i * tileSize, screenHeight / 2) // Position at bottom
          ..anchor = Anchor.topLeft);
      } else {
        add(SpriteComponent()
          ..sprite = await Sprite.load('dirt_long.png')
          ..size = Vector2(tileSize, tileSize)
          ..position =
              Vector2(i * tileSize, screenHeight / 2) // Position at bottom
          ..anchor = Anchor.topLeft);
      }
    }
  }
}

class GrassTiles extends Component with HasGameRef {
  final double tileSize = 32; // Tile size (32x32)

  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final tileCount = (screenWidth / tileSize).ceil(); // How many tiles fit

    for (int i = 0; i < tileCount; i++) {
      add(SpriteComponent()
            ..sprite = await Sprite.load('grass.png')
            ..size = Vector2(tileSize, tileSize)
            ..position = Vector2(
                i * tileSize, gameRef.size.y - tileSize) // Position at bottom
          );
    }
  }
}

// class SkyBackground extends Component with HasGameRef {
//   @override
//   Future<void> onLoad() async {
//     final screenWidth = gameRef.size.x;
//     final screenHeight = gameRef.size.y;

//     final colors = [
//       const Color(0xFF357ABD), // Deep Blue (largest)
//       const Color(0xFF4A90E2), // Medium Blue
//       const Color(0xFF6EB5FF), // Sky Blue
//       const Color(0xFF87CEFA), // Light Blue (smallest)
//     ];

//     final totalHeight = screenHeight / 2; // Only half of the screen

//     // Define relative weights for each section
//     final weights = [4, 3, 2, 1]; // First section is the biggest, last is smallest

//     // Calculate total weight
//     final weightSum = weights.reduce((a, b) => a + b);

//     // Create rectangles with proportional heights
//     double currentY = 0;
//     for (int i = 0; i < colors.length; i++) {
//       final rectHeight = (weights[i] / weightSum) * totalHeight;

//       add(RectangleComponent(
//         size: Vector2(screenWidth, rectHeight),
//         position: Vector2(0, currentY),
//         paint: Paint()..color = colors[i],
//       ));

//       currentY += rectHeight; // Move down for the next rectangle
//     }
//   }
// }

// class SunBackground extends Component with HasGameRef {
//   @override
//   Future<void> onLoad() async {
//     final screenWidth = gameRef.size.x;

//     final sun = CircleComponent(
//       radius: screenWidth * 0.05,
//       anchor: Anchor.topRight,
//       position: Vector2(screenWidth - 25, 25),
//       paint: Paint()..color = const Color(0xFFFFD700), // Gold color
//     );

//     add(sun);
//   }
// }

class GrassBackground extends Component with HasGameRef {
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;
    final grassDark = RectangleComponent(
      size: Vector2(screenWidth, screenHeight * 0.01),
      anchor: Anchor.topCenter,
      position: Vector2(screenWidth / 2, screenHeight / 2),
      paint: Paint()
        ..color = const Color.fromARGB(255, 47, 93, 9), // Green color
    );

    final grass = RectangleComponent(
      size: Vector2(screenWidth, screenHeight * 0.05),
      anchor: Anchor.topCenter,
      position: Vector2(screenWidth / 2, screenHeight / 2),
      paint: Paint()..color = const Color(0xFF7BC043), // Green color
    );

    add(grass);
    add(grassDark);
  }
}

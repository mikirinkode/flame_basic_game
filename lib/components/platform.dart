
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class PlatformComponent extends SpriteComponent with HasGameRef {
  bool _isMovingDown = true;
  
  // ⭐️ NEW: Field to store the position from the previous frame
  // Vector2 _lastPosition = Vector2.zero();

  // ⭐️ NEW: Getter to expose the previous position
  Vector2 lastPosition = Vector2.zero();

  double get top => position.y;
  double get bottom => position.y + size.y;
  double get left => position.x;
  double get right => position.x + size.x;

  PlatformComponent({required Vector2 initialPosition}) {
    position = initialPosition;
    lastPosition.setFrom(position);
  }

  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('stone_platform.png');
    size = Vector2(screenWidth / 5, screenHeight / 2);

    anchor = Anchor.topLeft;
    lastPosition.setFrom(position);
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    lastPosition.setFrom(position);
    
    final maxY = gameRef.size.y - (size.y / 2); // max y is the bottom of screen
    final minY = 0 + (size.y / 2); // min y is the top of screen
    // debugPrint("position.y: ${position.y}, isMovingDown: $_isMovingDown, gameRef.size.y: ${gameRef.size.y}, maxY: $maxY, minY: $minY");

    if (_isMovingDown) {
      position.y += 100 * dt;
      if (position.y >= maxY) {
        _isMovingDown = false;
      }
    } else {
      position.y -= 100 * dt;
      if (position.y <= minY) {
        _isMovingDown = true;
      }
    }
  }
}

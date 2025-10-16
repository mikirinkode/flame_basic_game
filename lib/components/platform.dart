
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class PlatformComponent extends SpriteComponent with HasGameRef {
  bool _isMovingDown = true;
  double get positionY => position.y;
  double get positionX => position.x;
  late double _endPositionX;
  double get endPositionX => _endPositionX;

  PlatformComponent({required Vector2 initialPosition}) {
    position = initialPosition;
  }

  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('stone_platform.png');
    size = Vector2(screenWidth / 5, screenHeight / 2);

    // position = Vector2(screenWidth / 5, screenHeight / 2);
    // position = Vector2(screenWidth / 5, screenHeight / 2 + 200);
    anchor = Anchor.topLeft;

    debugPrint("platformPosition: ${position.x}");

    _endPositionX = position.x + size.x;
  }

  @override
  void update(double dt) {
    super.update(dt);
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

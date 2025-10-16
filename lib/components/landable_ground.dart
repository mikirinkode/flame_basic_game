import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class LandableGround extends SpriteComponent with HasGameRef {
  bool _isMovingDown = true;
  bool _isMoveable = false;
  late Vector2 _size;
  late String _spritePath;

  // ⭐️ NEW: Field to store the position from the previous frame
  // Vector2 _lastPosition = Vector2.zero();

  // ⭐️ NEW: Getter to expose the previous position
  Vector2 lastPosition = Vector2.zero();

  double get top => position.y;
  double get bottom => position.y + size.y;
  double get left => position.x;
  double get right => position.x + size.x;

  LandableGround({
    required Vector2 initialPosition,
    required String spritePath,
    required Vector2 size,
    required bool isMoveable,
  }) {
    position = initialPosition;
    lastPosition.setFrom(position);
    _size = size;
    _spritePath = spritePath;
    _isMoveable = isMoveable;
  }

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load(_spritePath);
    size = _size;

    anchor = Anchor.topLeft;
    lastPosition.setFrom(position);
  }

  @override
  void update(double dt) {
    super.update(dt);

    lastPosition.setFrom(position);
    
    if (!_isMoveable) return;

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

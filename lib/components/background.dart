
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame_basic_game/ant_fitness_game.dart';
import 'package:flutter/foundation.dart';

class SkyBackground extends RectangleComponent {
  SkyBackground({required Vector2 size})
      : super(
            size: size,
            paint: Paint()..color = const Color(0xFF99DAFF)); // Sky blue
}

class SecondSkyBackground extends RectangleComponent {
  SecondSkyBackground({required Vector2 size})
      : super(
            size: Vector2(size.x, size.y / 2),
            paint: Paint()
              ..color = const Color.fromARGB(255, 69, 146, 235)); // Sky blue
}

class LeftGroundBackground extends SpriteComponent with HasGameRef {
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('ground.png');
    size = Vector2(screenWidth / 5, (screenHeight / 2) + designHeightBuffer);

    position = Vector2(0, screenHeight);
    anchor = Anchor.bottomLeft;
  }
}

class MiddleGroundBackground extends SpriteComponent with HasGameRef {
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('ground.png');
    size = Vector2(screenWidth / 5, (screenHeight / 2) + designHeightBuffer);

    position = Vector2(screenWidth / 2, screenHeight);
    anchor = Anchor.bottomCenter;
  }
}

class RightGroundBackground extends SpriteComponent with HasGameRef {
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('ground.png');
    size = Vector2(screenWidth / 5, (screenHeight / 2) + designHeightBuffer);

    position = Vector2(screenWidth, screenHeight);
    anchor = Anchor.bottomRight;
  }
}

class AntHouseComponent extends SpriteComponent with HasGameRef {
  late double _positionX;
  double get positionX => _positionX;
  late double _positionY;
  double get positionY => _positionY;

  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('ant_house.png');
    // size = Vector2(screenWidth / 5, screenHeight /2);

    position = Vector2(screenWidth / 2, (screenHeight / 2) + 50);
    anchor = Anchor.bottomCenter;

    _positionX = position.x - (size.x / 4);
    _positionY = position.y;
  }
}

class SeaBackground extends SpriteComponent with HasGameRef {
  late double _seaTopY;
  double get seaTopY => _seaTopY;
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('sea.png');
    // size = Vector2(screenWidth, screenHeight / 2);
    size = Vector2(screenWidth, screenHeight * 0.2);

    position = Vector2(screenWidth / 2, screenHeight);
    anchor = Anchor.bottomCenter;

    _seaTopY = position.y - size.y;
  }
}

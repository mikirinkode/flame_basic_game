import 'dart:async';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame_basic_game/ant.dart';
import 'package:flutter/material.dart';

const double designHeightBuffer =
    150; // this will be used to align the background because the background not aligned on the middle line due to merged between grass and dirt tile

class AntFitnessGame extends FlameGame {
  late AntHouseComponent antHouseComponent;
  late LeftGroundBackground leftGroundBackground;
  late LeftPlatformComponent leftPlatformComponent;
  late SeaBackground seaBackground;

  late Timer _antSpawnTimer;
  int _antCount = 0;

  AntFitnessGame() {
    _antSpawnTimer = Timer(
      1,
      onTick: _spawnAnt,
      repeat: true,
    );
  }

  @override
  FutureOr<void> onLoad() {
    final screenWidth = size.x;
    final screenHeight = size.y;
    antHouseComponent = AntHouseComponent();
    leftPlatformComponent = LeftPlatformComponent();
    leftGroundBackground = LeftGroundBackground();
    seaBackground = SeaBackground();

    add(SkyBackground(size: Vector2(screenWidth, screenHeight)));
    add(SecondSkyBackground(size: Vector2(screenWidth, screenHeight)));
    add(leftGroundBackground);
    add(MiddleGroundBackground());
    add(RightGroundBackground());
    add(leftPlatformComponent);
    add(RightPlatformComponent());
    add(antHouseComponent);
    add(seaBackground);

    // pauseEngine();
    startGame();
  }

  @override
  void update(double dt) {
    super.update(dt);
    _antSpawnTimer.update(dt);
  }

  void startGame() {
    resumeEngine();
    _antSpawnTimer.start();
  }

  void _spawnAnt() {
    // if (_antCount >= 1) {
    //   return;
    // }

    final screenWidth = size.x;
    final screenHeight = size.y;

    // ant start from the left of screen
    final antStartPos = Vector2(0, screenHeight / 2);
    final ant = Ant(startPosition: antStartPos);
    add(ant);
    _antCount++;
  }

  void reduceAntCount() {
    _antCount--;
  }
}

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

class LeftPlatformComponent extends SpriteComponent with HasGameRef {
  bool _isMovingDown = true;
  double get positionY => position.y;
  double get positionX => position.x;
  late double _endPositionX;
  double get endPositionX => _endPositionX;

  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('stone_platform.png');
    size = Vector2(screenWidth / 5, screenHeight / 2);

    // position = Vector2(screenWidth / 5, screenHeight / 2);
    position = Vector2(screenWidth / 5, screenHeight / 2 + 200);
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

class RightPlatformComponent extends SpriteComponent with HasGameRef {
  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('stone_platform.png');
    size = Vector2(screenWidth / 5, screenHeight / 2);

    position = Vector2((screenWidth / 5) * 3, screenHeight);
    anchor = Anchor.bottomLeft;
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

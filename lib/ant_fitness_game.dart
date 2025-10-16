import 'dart:async';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame_basic_game/components/ant.dart';
import 'package:flame_basic_game/components/background.dart';
import 'package:flame_basic_game/components/platform.dart';
import 'package:flutter/material.dart';

const double designHeightBuffer =
    150; // this will be used to align the background because the background not aligned on the middle line due to merged between grass and dirt tile

class AntFitnessGame extends FlameGame {
  late AntHouseComponent antHouseComponent;
  late LeftGroundBackground leftGroundBackground;
  late PlatformComponent leftPlatformComponent;
  late PlatformComponent rightPlatformComponent;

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
    leftPlatformComponent = PlatformComponent(
      initialPosition: Vector2(screenWidth /5, screenHeight/2),
    );
    rightPlatformComponent = PlatformComponent(
      initialPosition: Vector2((screenWidth / 5) * 3, screenHeight),
    );
    leftGroundBackground = LeftGroundBackground();
    seaBackground = SeaBackground();

    add(SkyBackground(size: Vector2(screenWidth, screenHeight)));
    add(SecondSkyBackground(size: Vector2(screenWidth, screenHeight)));
    add(leftGroundBackground);
    add(MiddleGroundBackground());
    add(RightGroundBackground());
    add(leftPlatformComponent);
    add(rightPlatformComponent);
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
    if (_antCount >= 1) {
      return;
    }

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

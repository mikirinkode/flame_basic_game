import 'dart:async';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame_basic_game/components/ant.dart';
import 'package:flame_basic_game/components/ant_house.dart';
import 'package:flame_basic_game/components/background.dart';
import 'package:flame_basic_game/components/ground.dart';
import 'package:flame_basic_game/components/landable_ground.dart';
import 'package:flame_basic_game/components/platform.dart';
import 'package:flame_basic_game/constants.dart';
import 'package:flutter/material.dart';

const double designHeightBuffer =
    150; // this will be used to align the background because the background not aligned on the middle line due to merged between grass and dirt tile

class AntFitnessGame extends FlameGame {
  ///
  /// GAME COMPONENTS
  ///
  late double screenWidth;
  late double screenHeight;
  late AntHouseComponent antHouse;
  late LandableGround leftGround;
  late LandableGround middleGround;
  late LandableGround rightGround;
  late LandableGround leftPlatform;
  late LandableGround rightPlatform;
  late SeaBackground seaBackground;

  ///
  /// GAME VARIABLES
  ///
  late Timer _leftAntSpawnTimer;
  late Timer _rightAntSpawnTimer;
  int _antCount = 0;

  AntFitnessGame() {
    _leftAntSpawnTimer = Timer(
      1,
      onTick: _spawnLeftAnt,
      repeat: true,
    );
    _rightAntSpawnTimer = Timer(
      1,
      onTick: _spawnRightAnt,
      repeat: true,
    );
  }

  @override
  FutureOr<void> onLoad() {
    screenWidth = size.x;
    screenHeight = size.y;
    final groundY = (screenHeight / 2) - GameConstants.groundHeightBuffer;
    final platformY =
        (screenHeight / 2) - GameConstants.platformHeightBuffer + 110;
    antHouse = AntHouseComponent();
    // leftGround = GroundComponent(
    //   initialPosition: Vector2(0, groundY),
    // );
    // leftPlatform = PlatformComponent(
    //   initialPosition: Vector2(screenWidth / 5, platformY),
    // );
    // middleGround = GroundComponent(
    //   initialPosition: Vector2((screenWidth / 5) * 2, groundY),
    // );
    // rightPlatform = PlatformComponent(
    //   initialPosition: Vector2((screenWidth / 5) * 3, platformY),
    // );
    // rightGround = GroundComponent(
    //   initialPosition: Vector2((screenWidth / 5) * 4, groundY),
    // );
    leftGround = LandableGround(
      initialPosition: Vector2(0, groundY),
      spritePath: 'ground.png',
      size: Vector2(screenWidth / 5,
          (screenHeight / 2) + GameConstants.groundHeightBuffer),
      isMoveable: false,
    );
    middleGround = LandableGround(
      initialPosition: Vector2((screenWidth / 5) * 2, groundY),
      spritePath: 'ground.png',
      size: Vector2(screenWidth / 5,
          (screenHeight / 2) + GameConstants.groundHeightBuffer),
      isMoveable: false,
    );
    rightGround = LandableGround(
      initialPosition: Vector2((screenWidth / 5) * 4, groundY),
      spritePath: 'ground.png',
      size: Vector2(screenWidth / 5,
          (screenHeight / 2) + GameConstants.groundHeightBuffer),
      isMoveable: false,
    );
    leftPlatform = LandableGround(
      initialPosition: Vector2(screenWidth / 5, platformY),
      spritePath: 'stone_platform.png',
      size: Vector2(screenWidth / 5, screenHeight / 2),
      isMoveable: true,
    );
    rightPlatform = LandableGround(
      initialPosition: Vector2((screenWidth / 5) * 3, platformY),
      spritePath: 'stone_platform.png',
      size: Vector2(screenWidth / 5, screenHeight / 2),
      isMoveable: true,
    );
    seaBackground = SeaBackground();

    add(SkyBackground(size: Vector2(screenWidth, screenHeight)));
    add(SecondSkyBackground(size: Vector2(screenWidth, screenHeight)));
    add(leftGround);
    add(middleGround);
    add(rightGround);
    add(leftPlatform);
    add(rightPlatform);
    add(antHouse);
    add(seaBackground);

    // pauseEngine();
    startGame();
  }

  @override
  void update(double dt) {
    super.update(dt);
    _leftAntSpawnTimer.update(dt);
    _rightAntSpawnTimer.update(dt);
  }

  void startGame() {
    resumeEngine();
    _leftAntSpawnTimer.start();
    _rightAntSpawnTimer.start();
  }

  void _spawnLeftAnt() {
    // if (_antCount >= 1) {
    //   return;
    // }

    // ant start from the left of screen
    final antStartPos = Vector2(0, screenHeight / 2);
    final ant = Ant(
      id: _antCount + 1,
      spritePath: 'ant_walk_ltr.png',
      direction: AntDirection.leftToRight,
      startPosition: antStartPos,
      anchor: Anchor.bottomRight,
    );
    add(ant);
    _antCount++;
  }

  void _spawnRightAnt() {
    // if (_antCount >= 1) {
    //   return;
    // }

    // ant start from the right of screen
    final antStartPos = Vector2(screenWidth, screenHeight / 2);
    final ant = Ant(
      id: _antCount + 1,
      spritePath: 'ant_walk_rtl.png',
      direction: AntDirection.rightToLeft,
      startPosition: antStartPos,
      anchor: Anchor.bottomLeft,
    );
    add(ant);
    _antCount++;
  }

  void reduceAntCount() {
    _antCount--;
  }
}

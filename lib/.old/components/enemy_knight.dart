import 'dart:async';
import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame/sprite.dart';
import 'package:flame_basic_game/.old/my_game.dart';
import 'package:flutter/material.dart';

class EnemyKnight extends SpriteAnimationComponent with HasGameRef<MyGame> {
  double _movementSpeed = 100; // Adjust movement speed

  double _health = 3; // Enemies now have 3 HP

  late SpriteAnimation attackAnimation;
  late SpriteAnimation runAnimation;

  late Timer attackTimer;
  bool isAttacking = false;

  EnemyKnight({
    required Vector2 startPosition,
    required Vector2 size,
    double health = 3,
    double movementSpeed = 100,
  }) : super(
          size: size,
          position: startPosition,
          anchor: Anchor.bottomLeft,
        ) {
    _movementSpeed = movementSpeed;
    _health = health;
    
    // Initialize the timer (deals damage every 1 second)
    attackTimer = Timer(0.35, onTick: () {
      if (isAttacking) {
        gameRef.tower.reduceTowerHealth(1);
      }
    }, repeat: true);
  }

  @override
  Future<void> onLoad() async {
    final runSheet = await gameRef.images.load('enemy_rookie_run.png');
    final attackSheet = await gameRef.images.load('enemy_rookie_attack.png');

    // Define the sprite animation (assuming 4 frames, each 32x32 pixels)
    runAnimation = SpriteAnimation.fromFrameData(
      runSheet,
      SpriteAnimationData.sequenced(
        amount: 4, // Number of frames
        stepTime: 0.1, // Time per frame (speed of animation)
        textureSize: Vector2(64, 64), // Size of each frame
      ),
    );

    attackAnimation = SpriteAnimation.fromFrameData(
      attackSheet,
      SpriteAnimationData.sequenced(
        amount: 4, // Number of frames
        stepTime: 0.15, // Time per frame (speed of animation)
        textureSize: Vector2(64, 64), // Size of each frame
      ),
    );

    animation = runAnimation; // Set the animation

    // flipHorizontally();
    // position.x += size.x; // Adjust position to compensate for flipping, but still it will go over the line
  }

  @override
  void update(double dt) {
    super.update(dt);
    attackTimer.update(dt);

    final isTowerReached = position.x <= gameRef.tower.towerEndPositionX;
    // final isTowerReached = position.x <= gameRef.size.x - 100;
    if (!isTowerReached) {
      if (position.x - (_movementSpeed * dt) <
          gameRef.tower.towerEndPositionX) {
        double randomValue = Random().nextDouble() * 9 + 1; // Range: [1, 10)
        position.x = gameRef.tower.towerEndPositionX - randomValue;
      } else {
        position.x -= _movementSpeed * dt;
      }
      // debugPrint("enemy position X: ${position.x}");
    } else if (!isAttacking) {
      isAttacking = true;
      animation = attackAnimation;
      attackTimer.start(); // Start dealing damage every second
    }
  }

  void takeDamage(double damage) {
    _health -= damage;
    // print("Enemy hit! HP: $health");
  final effect = ColorEffect(
      Colors.white.withOpacity(0.5), // White overlay
      EffectController(duration: 0.1, reverseDuration: 0.1), // Quick flash
    );
    add(effect);
    
    if (_health <= 0) {
      die();
    }
  }

  // bool checkCollisionWithTower() {
  //   return position.x < 50; // ✅ Assuming tower is at X = 50
  // }

  void die() {
    // gameRef.addCoins(5); // ✅ Give 5 coins per kill
    removeFromParent();
    gameRef.onEnemyKilled();
    debugPrint("Enemy killed!");
  }
}

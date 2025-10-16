import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame_basic_game/ant_fitness_game.dart';
import 'package:flutter/foundation.dart';

class Bug extends SpriteAnimationComponent with HasGameRef<AntFitnessGame> {
  double _movementSpeed = 100;

  late SpriteAnimation walkAnimation;

  Bug({
    required Vector2 startPosition,
    double movementSpeed = 100,
  }) : super(position: startPosition, anchor: Anchor.bottomRight) {
    _movementSpeed = movementSpeed;
  }

  @override
  Future<void> onLoad() async {
    // return super.onLoad();
    final walkSheet = await gameRef.images.load("bug_walk.png");

    walkAnimation = SpriteAnimation.fromFrameData(
      walkSheet,
      SpriteAnimationData.sequenced(
        amount: 3,
        stepTime: 0.1,
        textureSize: Vector2(90,96),
      ),
    );

    animation = walkAnimation;
  }

  @override
  void update(double dt) {
    super.update(dt);
    // house position
    final housePosition = gameRef.antHouseComponent.positionX;

    final isHouseReached = position.x >= housePosition;
    print("position.x: ${position.x}, housePosition: ${housePosition}");

    if (!isHouseReached) {
      position.x += _movementSpeed * dt;
    } else {
      removeFromParent();
    }
  }
}

import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame_basic_game/.old/components/enemy_knight.dart';
import 'package:flame_basic_game/.old/my_game.dart';
import 'package:flutter/material.dart';

class NewArrow extends SpriteComponent with HasGameRef<MyGame> {
  final Vector2 startPosition;
  final Vector2 targetPosition;
  late Vector2 controlPoint;
  double progress = 0.0;
  final double speed;
  final double damage;

  NewArrow(
    this.startPosition,
    this.targetPosition, {
    this.speed = 1.5,
    this.damage = 1,
  }) {
    position = startPosition;
    size = Vector2(20, 10); // Adjust arrow size

    // Set control point (higher Y value for arch)
    controlPoint = Vector2(
      (startPosition.x + targetPosition.x) / 2,
      startPosition.y - 0, // Adjust height of the arc
    );

    // To set the initial rotation dynamically (NEED TO CHECK AGAIN IF IT REALLY WORKS)
    double initialAngle = atan2(
        targetPosition.y - startPosition.y, targetPosition.x - startPosition.x);
    angle = initialAngle;
  }

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('arrow.png'); // Load arrow image
    anchor = Anchor.center;
  }

  @override
  void update(double dt) {
    super.update(dt);
    progress += dt * speed;
    if (progress >= 1.0) {
      removeFromParent();
      return;
    }

    // Bézier Curve Calculation
    double x = pow(1 - progress, 2) * startPosition.x +
        2 * (1 - progress) * progress * controlPoint.x +
        pow(progress, 2) * targetPosition.x;

    double y = pow(1 - progress, 2) * startPosition.y +
        2 * (1 - progress) * progress * controlPoint.y +
        pow(progress, 2) * targetPosition.y;

    // Calculate velocity (direction of movement)
    Vector2 velocity = Vector2(x - position.x, y - position.y);

    // Update position
    position = Vector2(x, y);

    // Set rotation angle based on velocity direction
    angle =
        velocity.angleTo(Vector2(1, 0)); // Rotate towards movement direction

    // Remove arrow if it goes off-screen
    if (position.x > gameRef.size.x ||
        position.y > gameRef.size.y ||
        position.x < 0 ||
        position.y < 0) {
      removeFromParent();
    }

    // Check for collision with enemies
    for (var enemy in gameRef.children.whereType<EnemyKnight>()) {
      if (checkCollision(enemy)) {
        enemy.takeDamage(damage);
        removeFromParent();
        break;
      }
    }
  }

  bool checkCollision(EnemyKnight enemy) {
    return toRect().overlaps(enemy.toRect());
  }
}

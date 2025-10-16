import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame_basic_game/.old/components/enemy_knight.dart';
import 'package:flame_basic_game/.old/my_game.dart';

class OldArrow extends SpriteComponent with HasGameRef<MyGame> {
   double speed = 500;
  final double damage; // 🔥 Now arrows have damage
  Vector2 velocity = Vector2.zero();

  OldArrow(
    Vector2 startPosition, {
    required this.damage,
    required double angle,
    this.speed = 500,
  }) {
    
    // 🔥 Start the arrow from a visible position
    position = startPosition.clone(); // Adjust offset based on Tower position

    // 🔥 Increase size for visibility
    size = Vector2(50, 15);
    anchor = Anchor.bottomCenter;

    // 🔥 Set rotation to match the angle
    this.angle = -angle;

    // 🔥 Calculate movement direction based on angle
    velocity = Vector2(cos(angle), -sin(angle)) * speed;
    // velocity = Vector2(cos(angle), -sin(angle)) * speed;

  }

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('arrow.png'); // Load arrow sprite
  }

  @override
  void update(double dt) {
// Move the arrow in the aimed direction
    position += velocity * dt;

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
        enemy.takeDamage(damage); // Reduce enemy health instead of instant kill
        removeFromParent(); // Arrow disappears after hit
        break;
      }
    }
  }

  bool checkCollision(EnemyKnight enemy) {
    return toRect().overlaps(enemy.toRect());
  }
}

import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/components/enemy.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/main.dart';

class Arrow extends SpriteComponent with HasGameRef<MyFlameGame> {
  final double speed = 500;
    final int damage; // 🔥 Now arrows have damage
  Vector2 velocity = Vector2.zero();

Arrow(Vector2 startPosition, {required this.damage, required double angle}) {
   // 🔥 Start the arrow from a visible position
    position = startPosition.clone() + Vector2(150, 75); // Adjust offset based on Tower position

    // 🔥 Increase size for visibility
    size = Vector2(50, 15); 
    anchor = Anchor.center;

    // 🔥 Set rotation to match the angle
    this.angle = angle;

    // 🔥 Calculate movement direction based on angle
    velocity = Vector2(cos(angle), sin(angle)) * speed;
  }


  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('arrow.png'); // Load arrow sprite
  }

  @override
  void update(double dt) {
    
    // position.x += speed * dt;

    // // Check if it moves off-screen
    // if (position.x > gameRef.size.x) {
    //   removeFromParent();
    // }


// Move the arrow in the aimed direction
    position += velocity * dt;

    // Remove arrow if it goes off-screen
    if (position.x > gameRef.size.x || position.y > gameRef.size.y || position.x < 0 || position.y < 0) {
      removeFromParent();
    }

    // Check for collision with enemies
    for (var enemy in gameRef.children.whereType<Enemy>()) {
      if (checkCollision(enemy)) {
        enemy.takeDamage(damage); // Reduce enemy health instead of instant kill
        removeFromParent(); // Arrow disappears after hit
        break;
      }
    }
  }

  bool checkCollision(Enemy enemy) {
    return toRect().overlaps(enemy.toRect());
  }
}

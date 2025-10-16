
// Enemy Component (Moves Left)
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/main.dart';

class Enemy extends SpriteComponent with HasGameRef<MyFlameGame> {
  final double speed = 50; // Enemy moves at 50 pixels per second
  int health = 3; // Enemies now have 3 HP
  bool isCollided = false; // ✅ Prevent multiple collisions

  Enemy(Vector2 screenSize, {double yOffset = 300}) {
    size = Vector2(75, 75);
    // position = Vector2(screenSize.x - 50, screenSize.y * 0.75); // Start at right side
    position = Vector2(screenSize.x , yOffset); // Start at right side
  }

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('enemy.png');
  }

  @override
  void update(double dt) {
    position.x -= speed * dt; // Move left
    // print("enemy position: ${position.x}");

    if (!isCollided && checkCollisionWithTower()) {
      isCollided = true; // ✅ Mark as collided to avoid multiple triggers
    gameRef.totalEnemiesKilled++;
      gameRef.reduceTowerHealth();
      removeFromParent();
      print("Enemy hit the tower!");
    }

    // 🛑 Remove enemy if it moves out of screen
    if (position.x + size.x < 0) {
      removeFromParent();
      print("Enemy removed");
    }
  }
// @override
// void render(Canvas canvas) {
//   super.render(canvas);

//   // Enemy's bounding box
//   final enemyRect = toRect();

//   // Correct health bar position (above the enemy)
//   final healthBarX = enemyRect.left;
//   final healthBarY = enemyRect.top - 6; // Small offset above the enemy

//   // Define health bar width dynamically based on HP
//   double barWidth = enemyRect.width * (health / 3);
//   double barHeight = 4; // Keep it small but visible

//   // Draw the background bar (gray for contrast)
//   final bgPaint = Paint()..color = const Color(0xFFAAAAAA);
//   canvas.drawRect(
//     Rect.fromLTWH(healthBarX, healthBarY, enemyRect.width, barHeight),
//     bgPaint,
//   );

//   // Draw the actual red health bar (scaled with HP)
//   final hpPaint = Paint()..color = const Color(0xFFFF0000);
//   canvas.drawRect(
//     Rect.fromLTWH(healthBarX, healthBarY, barWidth, barHeight),
//     hpPaint,
//   );
// }


  void takeDamage(int damage) {
    health -= damage;
    print("Enemy hit! HP: $health");

    if (health <= 0) {
      die();
    }
  }

  bool checkCollisionWithTower() {
    return position.x < 50; // ✅ Assuming tower is at X = 50
  }

  void die() {
    gameRef.addCoins(5); // ✅ Give 5 coins per kill
    removeFromParent();
    gameRef.totalEnemiesKilled++;
    print("Enemy killed! +5 coins");
  }

}

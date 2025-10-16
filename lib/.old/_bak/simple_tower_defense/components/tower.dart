import 'dart:math';

import 'package:flame/components.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/components/arrow.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/components/enemy.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/main.dart';

class Tower extends SpriteComponent with HasGameRef<MyFlameGame> {
  final int _defaultHealth = 5;
  final int _defaultAttack = 1;
  int _towerHealth = 5; // ✅ Tower starts with 10 HP
  int get health => _towerHealth;
  int get attack => _towerAttack;
  int _towerAttack = 1; // ✅ Tower starts with 1 attack
  int _totalEnemyKilled = 0;
  late Timer shootTimer;

  Tower(Vector2 screenSize) {
    // size = Vector2(80, 100);
    // position = Vector2(50, screenSize.y * 0.75 - size.y);
    size = Vector2(200, 200);
    position = Vector2(-50, 175);

    // Timer to shoot arrows every 1.5 seconds
    shootTimer = Timer(1.5, onTick: shootArrow, repeat: true);
  }

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('tower_bw.png');

    shootTimer.start();
  }

  void shootArrow() {
      final enemies = gameRef.children.whereType<Enemy>().toList();

  if (enemies.isEmpty) return; // No enemies, don't shoot

  // Find the closest enemy
  enemies.sort((a, b) {
    return (position.distanceTo(a.position)).compareTo(position.distanceTo(b.position));
  });

  final closestEnemy = enemies.first;
  
  // Calculate the angle towards the enemy
  final Vector2 direction = (closestEnemy.position - position).normalized();
  final double angle = atan2(direction.y, direction.x);

  // Create and shoot the arrow
  final arrow = Arrow( position.clone(), angle: angle, damage: _towerAttack);
  gameRef.add(arrow);

    // final arrow = Arrow(Vector2((position.x - 50) + size.x, position.y + size.y / 2), damage: _towerAttack);
    // gameRef.add(arrow);
  print("Arrow fired at angle: $angle from position: ${position.toString()}");
  }

  void upgradeTower(){
    _towerHealth += 5;
    _towerAttack += 1;
    print("Tower upgraded! New attack: $_towerAttack. New HP: $_towerHealth");
  }

  void reduceTowerHealth(){
    _towerHealth -= 1;
    print("Tower hit! New HP: $_towerHealth");
  }

  void resetTowerStats(){
    _towerHealth = _defaultHealth;
    _towerAttack = _defaultAttack;
    print("Tower stats reset! New attack: $_towerAttack. New HP: $_towerHealth");
  }

  @override
  void update(double dt) {
     // Check if there are enemies on the screen
    bool hasEnemies = gameRef.children.whereType<Enemy>().isNotEmpty;

    if (hasEnemies) {
      shootTimer.update(dt);
    }
  }
}

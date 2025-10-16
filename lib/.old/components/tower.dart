import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/effects.dart';
import 'package:flame_basic_game/.old/components/new_arrow.dart';
import 'package:flame_basic_game/.old/components/tower_arrow.dart';
import 'package:flame_basic_game/.old/components/enemy_knight.dart';
import 'package:flame_basic_game/.old/my_game.dart';
import 'package:flutter/material.dart';

class Tower extends SpriteComponent with HasGameRef<MyGame> {
  Tower({required Vector2 position})
      : super(
          size: Vector2(631 / 6, 1196 / 6),
          anchor: Anchor.bottomLeft,
          position: position,
        );

  // TOWER HEALTH
  final double _defaultHealth = 50;
  double _maxHealth = 50;
  double _health = 50;
  double get health => _health;
  double get maxHealth => _maxHealth;

  // TOWER ATTACK
  final double _defaultAttack = 2;
  double _attack = 2;
  double get attack => _attack;
  final double _defaultAttackSpeed = 500;
  double _attackSpeed = 500;
  double get attackSpeed => _attackSpeed;

  // TOWER POSITION FOR COLLISION WITH ENEMY
  late double _towerEndPositionX;
  double get towerEndPositionX => _towerEndPositionX;

  // TOWER SHOT
  late Timer shootTimer = Timer(1, onTick: shootArrow, repeat: true);

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('tower.png');

    _towerEndPositionX = position.x + (size.x / 2);
    debugPrint("Tower Position: $position, Size: $size");
    debugPrint("Tower End Position: $_towerEndPositionX");

    shootTimer.start();
  }

  @override
  void update(double dt) {
    bool hasEnemies = gameRef.children.whereType<EnemyKnight>().isNotEmpty;

    if (hasEnemies) {
      shootTimer.update(dt);
    }
  }

  void reduceTowerHealth(double damage) {
    if (_health <= 0) return;
    _health -= damage;
    debugPrint("Tower hit $damage dmg! New HP: $_health");

      final effect = ColorEffect(
      Colors.white.withOpacity(0.1), // White overlay
      EffectController(duration: 0.1, reverseDuration: 0.1), // Quick flash
    );
    add(effect);
  }

  void shootArrow() {
    final enemies = gameRef.children.whereType<EnemyKnight>().toList();

    if (enemies.isEmpty) return; // No enemies, don't shoot

    // Find the closest enemy
    enemies.sort((a, b) {
      return (position.distanceTo(a.position))
          .compareTo(position.distanceTo(b.position));
    });

    final closestEnemy = enemies.first;
    final arrowPosition = Vector2(
      position.x + (size.x / 2),
      position.y - (size.y / 2),
    );

    final targetPosition = Vector2(
      closestEnemy.position.x + (closestEnemy.size.x / 4),
      closestEnemy.position.y - (closestEnemy.size.y / 4),
    );

    final arrow = NewArrow(
      arrowPosition,
      targetPosition,
      damage: attack,
    );

    gameRef.add(arrow);
  }
  // void shootArrow() {
  //   final enemies = gameRef.children.whereType<EnemyKnight>().toList();

  //   if (enemies.isEmpty) return; // No enemies, don't shoot

  //   // Find the closest enemy
  //   enemies.sort((a, b) {
  //     return (position.distanceTo(a.position))
  //         .compareTo(position.distanceTo(b.position));
  //   });

  //   final closestEnemy = enemies.first;

  //   //     final Vector2 direction = (closestEnemy.position - position).normalized();
  //   // final double angle = atan2(direction.y, direction.x);

  //   // Adjust enemy center position (since anchor is bottomLeft)
  //   final enemyCenter = closestEnemy.position +
  //       Vector2(closestEnemy.size.x, -closestEnemy.size.y * 2);

  //   // Calculate direction and angle
  //   final Vector2 direction = (enemyCenter - position).normalized();
  //   final double angle = atan2(direction.y, direction.x);

  //   debugPrint("T. Tower Position: $position");
  //   debugPrint("T. Enemy Position: ${closestEnemy.position}");
  //   debugPrint("T. Enemy Center: $enemyCenter");
  //   debugPrint("T. Direction Vector: $direction");
  //   debugPrint("T. Arrow fired at angle: $angle");

  //   final arrowPosition = Vector2(
  //     position.x + (size.x / 2),
  //     position.y - (size.y / 2),
  //   );

  //   // Create and shoot the arrow
  //   final arrow = TowerArrow(
  //     arrowPosition,
  //     angle: angle,
  //     damage: _attack,
  //   );
  //   gameRef.add(arrow);
  //   debugPrint(
  //       "Arrow fired at angle: $angle from position: ${position.toString()}");
  // }

  void upgrade() {
    final newHealth = 5 * gameRef.currentWave;
    _maxHealth += newHealth;
    _health += newHealth;

    _attack += 1;
    print("Tower upgraded! New attack: $_attack. New HP: $_health");
  }

  void resetTowerStats() {
    _health = _defaultHealth;
    _maxHealth = _defaultHealth;
    _attack = _defaultAttack;
    _attackSpeed = _defaultAttackSpeed;
    print("Tower stats reset! New attack: $_attack. New HP: $_health");
  }
}

///
/// OLD CODE
/// 
// class Tower extends Component with HasGameRef {

//   late double _towerEndPositionX;
//   double get towerEndPositionX => _towerEndPositionX;

//   @override
//   FutureOr<void> onLoad() {
//     final screenWidth = gameRef.size.x;
//     final screenHeight = gameRef.size.y;

//     // Position 
//     // position anchor is from bottom left
//     // Y will always start or stick to middle of screen
//     const anchor = Anchor.bottomLeft;
//     final positionY = screenHeight / 2;

//     // W means width
//     // h means height
//     // foundation is bottom of tower
//     // body is body of tower
//     const towerScale = 2;
//     const foundationW = 90.0;
//     const foundationH = 50.0;
//     const foundationPosisitionX = 10.0;

//     _towerEndPositionX = foundationPosisitionX + foundationW;

//     const bodyW = foundationW - 20;
//     const bodyH = 150.0;
//     const bodyPositionX = foundationPosisitionX + ((foundationW - bodyW) / 2);

//     const doorW = bodyW/3;
//     const doorH = foundationH / 1.5;
//     const doorPositionX = foundationPosisitionX + (foundationW / 2);

//     final foundation = RectangleComponent(
//       anchor: anchor,
//       size: Vector2(foundationW, foundationH),
//       position: Vector2(foundationPosisitionX, positionY),
//       paint: Paint()..color = Colors.blueGrey,
//     );

//     final body = RectangleComponent(
//       anchor: anchor,
//       size: Vector2(bodyW, bodyH),
//       position: Vector2(bodyPositionX, positionY),
//       paint: Paint()..color = Colors.blueGrey,
//     );

//     final door = RectangleComponent(
//       anchor: Anchor.bottomCenter,
//       size: Vector2(doorW, doorH),
//       position: Vector2(doorPositionX, positionY),
//       paint: Paint()..color = const Color.fromARGB(255, 82, 54, 44)
//     );


//     for (int i = 0; i < (bodyW / 20); i++) {
//       const crownW = 10.0;
//       const crownH = bodyH + 10;
//       final crown = RectangleComponent(
//         anchor: anchor,
//         size: Vector2(crownW, crownH),
//         position: Vector2(bodyPositionX + (i * crownW * 2), positionY),
//         paint: Paint()..color = Colors.blueGrey,
//       );

//       add(crown);
//     }

//     add(body);
//     add(foundation);
//     add(door);
//   }
// }

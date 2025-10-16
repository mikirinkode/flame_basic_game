import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame_basic_game/.old/my_game.dart';
import 'package:flutter/material.dart';

class HUD extends Component with HasGameRef<MyGame> {
  // late TextComponent waveText;
  // late TextComponent healthText;
  // late TextComponent attackText;
  // late TextComponent coinText;
  // late TextComponent enemiesText;
  late RectangleComponent healthBar;

  @override
  FutureOr<void> onLoad() {
    // debugPrint("tower x size: ${gameRef.tower.size.x}");
    // debugPrint("tower position x: ${gameRef.tower.position.x}");
    // debugPrint("tower position y: ${gameRef.tower.position.y}");

    // final healthBarWidth = gameRef.tower.size.x;
    // const healthBarHeight = 10.0;

    // // const healthBarAnchor = Anchor.bottomLeft;
    // final healthBarPosX = gameRef.tower.position.x;
    // final healthBarPosY =
    //     (gameRef.tower.position.y - gameRef.tower.size.y - 20); // 20 is offset

    // final healthBg = RectangleComponent(
    //   size: Vector2(healthBarWidth, healthBarHeight),
    //   position: Vector2(healthBarPosX, healthBarPosY),
    //   anchor: Anchor.bottomLeft,
    //   paint: Paint()..color = const Color.fromARGB(255, 112, 13, 13),
    // );

    // healthBar = RectangleComponent(
    //   size: Vector2(healthBarWidth, healthBarHeight),
    //   position: Vector2(healthBg.position.x, healthBarPosY),
    //   anchor: Anchor.bottomLeft,
    //   paint: Paint()..color = const Color.fromARGB(255, 0, 200, 67),
    // );

    // addAll([
    //   healthBg,
    //   healthBar,
    // ]);
  }

  @override
  void update(double dt) {
    // final maxHealth = gameRef.tower.maxHealth;
    // final currentHealth = gameRef.tower.health;
    // healthBar.size.x = (currentHealth / maxHealth) * gameRef.tower.size.x;


  }
}

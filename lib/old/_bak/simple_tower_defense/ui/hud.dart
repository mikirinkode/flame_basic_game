import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flutter/material.dart';
import '../main.dart';

import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flame/text.dart';
import 'package:flutter/material.dart';

class HUD extends PositionComponent with HasGameRef<MyFlameGame> {
  late TextComponent healthText;
  late TextComponent coinText;
  late TextComponent attackText;
  late TextComponent waveText;
  late TextComponent enemiesText;

  @override
  Future<void> onLoad() async {
    // Current Wave and Max Wave Display
    waveText = TextComponent(
      text: "Wave: ${gameRef.currentWave} / ${gameRef.maxWaves}",
      position: Vector2(100, 0),
      textRenderer:
          TextPaint(style: const TextStyle(fontSize: 18, color: Colors.white)), 
    );

    // Tower Health Display
    healthText = TextComponent(
      text: "Tower Health: ${gameRef.tower.health}",
      position: Vector2(0, 25),
      textRenderer:
          TextPaint(style: const TextStyle(fontSize: 18, color: Colors.white)),
    );

    // Tower Attack Display
    attackText = TextComponent(
      text: "Tower Attack: ${gameRef.tower.attack}",
      position: Vector2(0, 50),
      textRenderer:
          TextPaint(style: const TextStyle(fontSize: 18, color: Colors.white)),
    );

    // Coin Display
    coinText = TextComponent(
      text: "Coins: ${gameRef.coins}",
      textRenderer:
          TextPaint(style: const TextStyle(fontSize: 18, color: Colors.yellow)),
    );

    enemiesText = TextComponent(
      text: "Spawned: ${gameRef.totalEnemiesSpawned}, killed: ${gameRef.totalEnemiesKilled}",
      position: Vector2(100, 25),
      textRenderer:
          TextPaint(style: const TextStyle(fontSize: 18, color: Colors.yellow)),
    );

    final button = FlatButton(
      "Upgrade Tower",
      size: Vector2(200, 50),
      position: Vector2(100, 100),
      onReleased: () {
        gameRef.upgradeTower();
      },
    );

    addAll([
      waveText,
      healthText,
      attackText,
      coinText,
      button,
      enemiesText,
    ]);
  }

  @override
  void update(double dt) {
    super.update(dt);
    healthText.text = "Health: ${gameRef.tower.health}";
    coinText.text = "Coins: ${gameRef.coins}";
    attackText.text = "Attack: ${gameRef.tower.attack}";
    waveText.text = "Wave: ${gameRef.currentWave} / ${gameRef.maxWaves}";
    enemiesText.text = "Spawned: ${gameRef.totalEnemiesSpawned}, killed: ${gameRef.totalEnemiesKilled}";
  }
}

class FlatButton extends ButtonComponent {
  FlatButton(
    String text, {
    super.size,
    super.onReleased,
    super.position,
  }) : super(
          button: ButtonBackground(const Color(0xffece8a3)),
          buttonDown: ButtonBackground(Colors.red),
          children: [
            TextComponent(
              text: text,
              textRenderer: TextPaint(
                style: TextStyle(
                  fontSize: 0.5 * size!.y,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xffdbaf58),
                ),
              ),
              position: size / 2.0,
              anchor: Anchor.center,
            ),
          ],
          anchor: Anchor.center,
        );
}

class ButtonBackground extends PositionComponent with HasAncestor<FlatButton> {
  final _paint = Paint()..style = PaintingStyle.stroke;

  late double cornerRadius;

  ButtonBackground(Color color) {
    _paint.color = color;
  }

  @override
  void onMount() {
    super.onMount();
    size = ancestor.size;
    cornerRadius = 0.3 * size.y;
    _paint.strokeWidth = 0.05 * size.y;
  }

  late final _background = RRect.fromRectAndRadius(
    size.toRect(),
    Radius.circular(cornerRadius),
  );

  @override
  void render(Canvas canvas) {
    canvas.drawRRect(_background, _paint);
  }
}

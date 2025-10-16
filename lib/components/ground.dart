import 'package:flame/components.dart';
import 'package:flame_basic_game/ant_fitness_game.dart';

class GroundComponent extends SpriteComponent with HasGameRef {

  double get top => position.y;
  double get bottom => position.y + size.y;
  double get left => position.x;
  double get right => position.x + size.x;
  
  GroundComponent({required Vector2 initialPosition}) {
    position = initialPosition;
  }


  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('ground.png');
    size = Vector2(screenWidth / 5, (screenHeight / 2) + designHeightBuffer);

    anchor = Anchor.topLeft;
  }
}
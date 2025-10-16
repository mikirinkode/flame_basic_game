import 'package:flame/components.dart';

class AntHouseComponent extends SpriteComponent with HasGameRef {
  late double _positionX;
  double get positionX => _positionX;
  late double _positionY;
  double get positionY => _positionY;

  @override
  Future<void> onLoad() async {
    final screenWidth = gameRef.size.x;
    final screenHeight = gameRef.size.y;

    sprite = await Sprite.load('ant_house.png');
    // size = Vector2(screenWidth / 5, screenHeight /2);

    position = Vector2(screenWidth / 2, (screenHeight / 2) + 50);
    anchor = Anchor.bottomCenter;

    _positionX = position.x - (size.x / 4);
    _positionY = position.y;
  }
}

import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class Player extends CircleComponent {
  late Vector2 _originalPosition;
  Player({
    required super.position,
    required double radius,
    Color color = Colors.white,
  }) : super(
          anchor: Anchor.bottomCenter,
          radius: radius,
          paint: Paint()
            ..color = color
            ..style = PaintingStyle.fill,
        ) {
    _originalPosition = position.clone();
  }

  @override
  void update(double dt) {
    super.update(dt);
    
  }
}

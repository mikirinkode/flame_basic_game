import 'dart:async';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame_basic_game/.old/game_app.dart';
import 'package:flame_basic_game/pose_game_app.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(PoseGameApp());
}

import 'package:flame/game.dart';
import 'package:flame_basic_game/ant_fitness_game.dart';
import 'package:flame_basic_game/.old/my_game.dart';
import 'package:flame_basic_game/.old/overlay/game_over_overlay.dart';
import 'package:flame_basic_game/.old/overlay/main_menu_overlay.dart';
import 'package:flutter/material.dart';

class PoseGameApp extends StatefulWidget {
  const PoseGameApp({super.key});

  @override
  State<PoseGameApp> createState() => _PoseGameAppState();
}

class _PoseGameAppState extends State<PoseGameApp> {
  late AntFitnessGame game;

  @override
  void initState() {
    super.initState();
    game = AntFitnessGame();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blueGrey[900],
        body: SafeArea(
          child: GameWidget(
            game: game,
            // initialActiveOverlays: const [MainMenuOverlay.name],
            overlayBuilderMap: { 
              MainMenuOverlay.name: (context, AntFitnessGame game) {
                return MainMenuOverlay(
                  onGameStarted: () {
                    game.overlays
                        .remove(MainMenuOverlay.name); // Hide menu
                    game.startGame();
                  },
                );
              },
            },
          ),
        ),
      ),
    );
  }
}
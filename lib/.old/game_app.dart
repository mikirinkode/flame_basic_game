import 'package:flame/game.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/main.dart';
import 'package:flame_basic_game/.old/overlay/game_over_overlay.dart';
import 'package:flame_basic_game/.old/overlay/game_stat_overlay.dart';
import 'package:flame_basic_game/.old/overlay/main_menu_overlay.dart';
import 'package:flame_basic_game/.old/overlay/wave_overlay.dart';
import 'package:flame_basic_game/.old/overlay/win_overlay.dart';
import 'package:flame_basic_game/.old/constants.dart';
import 'package:flame_basic_game/.old/my_game.dart';
import 'package:flutter/material.dart';

class GameApp extends StatefulWidget {
  const GameApp({super.key});

  @override
  State<GameApp> createState() => _GameAppState();
}

class _GameAppState extends State<GameApp> {
  late MyGame game;

  @override
  void initState() {
    super.initState();
    game = MyGame();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blueGrey[900],
        body: SafeArea(
          child: GameWidget(
            game: game,
            overlayBuilderMap: {
              GameOverOverlay.name: (context, MyGame game) {
                return GameOverOverlay(
                  onGameRestarted: () {
                    game.overlays.remove(GameOverOverlay.name);
                    game.startGame();
                  },
                );
              },
              MainMenuOverlay.name: (context, MyGame game) {
                return MainMenuOverlay(
                  onGameStarted: () {
                    game.overlays
                        .remove(MainMenuOverlay.name); // Hide menu
                    game.startGame();
                  },
                );
              },
              WinOverlay.name: (context, MyGame game) {
                return WinOverlay(
                  onRestart: () {
                    game.startGame();
                    game.overlays.remove(WinOverlay.name);
                  },
                );
              },
              WaveOverlay.name: (context, MyGame game) {
                return WaveOverlay(
                  waveNumber: game.currentWave,
                  screenHeight: game.size.y,
                );
              },
              GameStatOverlay.name: (context, MyGame game) {
                return GameStatOverlay(
                  screenHeight: game.size.y,
                  gameRef: game,
                );
              }
            },
            initialActiveOverlays: const [MainMenuOverlay.name],
          ),
          //   child: Center(
          //     child: FittedBox(
          //       child: SizedBox(
          //           width: gameWidth,
          //           height: gameHeight,
          //           // height: context.size?.height ?? gameHeight,
          //           child: GameWidget(game: game),),
          //     ),
          //   ),
        ),
      ),
    );
  }
}

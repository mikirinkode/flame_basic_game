import 'dart:async';

import 'package:flame/camera.dart';
import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/text.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/components/enemy.dart';
import 'package:flame_basic_game/.old/data/game_stats_model.dart';
import 'package:flame_basic_game/.old/overlay/game_over_overlay.dart';
import 'package:flame_basic_game/.old/overlay/game_stat_overlay.dart';
import 'package:flame_basic_game/.old/overlay/wave_overlay.dart';
import 'package:flame_basic_game/.old/overlay/win_overlay.dart';
import 'package:flame_basic_game/.old/components/background.dart';
import 'package:flame_basic_game/.old/components/enemy_knight.dart';
import 'package:flame_basic_game/.old/hud.dart';
import 'package:flame_basic_game/.old/player.dart';
import 'package:flame_basic_game/.old/components/tower.dart';
import 'package:flutter/material.dart';

class MyGame extends FlameGame {
  // GAME COMPONENT
  late Tower _tower;
  Tower get tower => _tower;
  int _coins = 0;
  int get coins => _coins;

  final ValueNotifier<GameStatsModel?> gameStatsNotifier =
      ValueNotifier<GameStatsModel?>(null);
  // late GameStatsModel _gameStatsModel;
  // GameStatsModel get gameStatsModel => _gameStatsModel;

  // ENEMY SYSTEM
  late Timer _enemySpawnTimer;

  // WAVE SYSTEM
  int _currentWave = 1; // Starting with wave 1
  int get currentWave => _currentWave;
  int _enemyCountInCurrentWave = 0;
  int _maxEnemyPerWave = 3;
  final int _maxWaves = 5;
  int get maxWaves => _maxWaves;
  bool _startWave = true;
  bool _isAllEnemySpawned = false;
  int _totalEnemiesSpawned = 0;
  int _totalEnemiesKilled = 0;
  Timer? _nextWaveTimer;
  bool _isPreparingNextWave = false; // Prevent multiple executions

  MyGame() {
    _enemySpawnTimer = Timer(
      1,
      onTick: spawnEnemy,
      repeat: true,
    );
  }

  @override
  Color backgroundColor() {
    return Color(0xFF412134);
  }

  @override
  FutureOr<void> onLoad() {
    final screenWidth = size.x;
    final screenHeight = size.y;
    _tower = Tower(position: Vector2(10, screenHeight / 2));

    gameStatsNotifier.value = GameStatsModel(
      coins: coins,
      towerAttack: tower.attack,
      towerHealth: tower.health,
      towerMaxHealth: tower.maxHealth,
      currentWave: currentWave,
      maxWaves: maxWaves,
    );

    add(SkyBackground());
    add(CloudBackground());
    add(MountainBackground());
    add(DirtTiles());
    add(_tower);
    add(HUD());

    pauseEngine();

        // add(
      // RouterComponent(
        // initialRoute: 'menu',
        // routes: {
        //   'menu': Route(
        //     MenuScreen(),
        //     transition: RouteTransition.fade(), // Fade effect
        //   ),
        //   'game': Route(
        //     GameScreen(),
        //     transition: RouteTransition.slide(direction: AxisDirection.left), // Slide effect
        //   ),
        //   'gameover': Route(
        //     GameOverScreen(),
        //     transition: RouteTransition.scale(), // Zoom effect
        //   ),
        // },
      // ),
    // );
  }

  @override
  void update(double dt) async {
    super.update(dt);
    _enemySpawnTimer.update(dt);
    _nextWaveTimer?.update(dt);

    gameStatsNotifier.value = GameStatsModel(
      coins: coins,
      towerAttack: tower.attack,
      towerHealth: tower.health,
      towerMaxHealth: tower.maxHealth,
      currentWave: currentWave,
      maxWaves: maxWaves,
    );

    final waveCleared = !_startWave &&
        children.whereType<EnemyKnight>().isEmpty &&
        _enemyCountInCurrentWave >= _maxEnemyPerWave &&
        _currentWave < _maxWaves;

    // debugPrint("U. startWave: $startWave");
    // debugPrint("U. currentWave: $currentWave");
    // debugPrint("U. enemyCountInCurrentWave: $enemyCountInCurrentWave");

    // print('waveCleared: $waveCleared');
    // Check if current wave is cleared and prepare for next wave
    if (waveCleared && !_isPreparingNextWave) {
      _isPreparingNextWave = true;

      Future.delayed(const Duration(seconds: 2), () {
        _startWave = true;
        // Prepare for next wave:
        _currentWave++;
        _maxEnemyPerWave += (_currentWave * 2);
        _enemyCountInCurrentWave = 0;
        _isPreparingNextWave = false;

        // Show overlay to notify wave started
        overlays.add(WaveOverlay.name);

        // Wait 1 second, then remove overlay and start next wave
        _nextWaveTimer = Timer(2, onTick: () {
          overlays.remove(WaveOverlay.name);
          _startWave = false;

          // Restart enemy spawn timer for next wave
          _enemySpawnTimer.start();
        });
      });
      _nextWaveTimer?.start();
    }

    // if (currentWave >= maxWaves) {
    //   debugPrint('All waves are cleared!');
    //   debugPrint("isAllEnemySpawned: $isAllEnemySpawned");
    //   debugPrint("totalEnemiesSpawned: $totalEnemiesSpawned");
    //   debugPrint("totalEnemiesKilled: $totalEnemiesKilled");
    // }

    // lose condition
    if (_tower.health <= 0) {
      Future.delayed(const Duration(seconds: 2), () {
        pauseEngine();
        overlays.add(GameOverOverlay.name);
        overlays.remove(GameStatOverlay.name);
      });
    }

    // win condition
    if (_isAllEnemySpawned &&
        children.whereType<EnemyKnight>().isEmpty &&
        _totalEnemiesKilled == _totalEnemiesSpawned &&
        _totalEnemiesSpawned != 0) {
      Future.delayed(const Duration(seconds: 2), () {
        pauseEngine();
        overlays.add(WinOverlay.name);
        overlays.remove(GameStatOverlay.name);
      });
    }
  }

  void startGame() {
    resetGameStats();

    resumeEngine();
    _enemySpawnTimer.start();
    overlays.add(GameStatOverlay.name);
    overlays.add(WaveOverlay.name);
    Future.delayed(const Duration(seconds: 1), () {
      overlays.remove(WaveOverlay.name);
    });
  }

  spawnEnemy() {
    final screenWidth = size.x;
    final screenHeight = size.y;

    final isFinalEnemy = (_currentWave == _maxWaves) &&
        (_enemyCountInCurrentWave == _maxEnemyPerWave - 1);

    if (isFinalEnemy) {
      final finalEnemySize = Vector2(64, 64);
      final finalEnemyStartPos = Vector2(screenWidth, screenHeight / 2);
      final finalEnemy = EnemyKnight(
        startPosition: finalEnemyStartPos,
        size: finalEnemySize,
        movementSpeed: 20,
        health: 500,
      );
      add(finalEnemy);
    } else {
      final isFinalWave = (_currentWave == _maxWaves);
      final double enemyHealth = (_currentWave + 3) + (isFinalWave ? 5 : 0);
      final enemySize = Vector2(64, 64);
      final enemyStartPos = Vector2(screenWidth, screenHeight / 2);
      final enemy = EnemyKnight(
        startPosition: enemyStartPos,
        size: enemySize,
        health: enemyHealth,
      );
      add(enemy);
    }
    _enemyCountInCurrentWave++;
    _totalEnemiesSpawned++;

    if (_enemyCountInCurrentWave >= _maxEnemyPerWave) {
      _enemySpawnTimer.stop();
      _startWave = false;
      debugPrint('Start wave: $_startWave');

      if (_currentWave == _maxWaves) {
        _isAllEnemySpawned = true;
        debugPrint("All waves completed!");
      }
    }
  }

  void onEnemyKilled() {
    _totalEnemiesKilled++;
    _coins++;
  }

  void upgradeTower() {
    if (coins >= 3) {
      _coins -= 3;
      _tower.upgrade();
    }
  }

  void resetGameStats() {
    // 🔹 Remove all enemies
    children
        .whereType<EnemyKnight>()
        .toList()
        .forEach((enemy) => enemy.removeFromParent());

    // RESET GAME
    tower.resetTowerStats();
    _coins = 0;

    // RESET WAVE
    _currentWave = 1;
    _enemyCountInCurrentWave = 0;
    _maxEnemyPerWave = 3;
    _startWave = true;
    _isAllEnemySpawned = false;
    _totalEnemiesSpawned = 0;
    _totalEnemiesKilled = 0;
    _isPreparingNextWave = false;
    // isGameOver = false;
    // gameStarted = true;
  }
}

import 'dart:math';

import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame/components.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/components/background.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/components/enemy.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/components/tower.dart';
import 'package:flame_basic_game/.old/overlay/game_over_overlay.dart';
import 'package:flame_basic_game/.old/_bak/simple_tower_defense/ui/hud.dart';
import 'package:flame_basic_game/.old/overlay/main_menu_overlay.dart';
import 'package:flame_basic_game/.old/overlay/wave_overlay.dart';
import 'package:flame_basic_game/.old/overlay/win_overlay.dart';
import 'package:flutter/material.dart';

void main() {
  final myGame = MyFlameGame();
  runApp(
    SafeArea(
      child: GameWidget(
        game: myGame,
        overlayBuilderMap: {
          GameOverOverlay.name: (context, MyFlameGame game) {
            return GameOverOverlay(
              onGameRestarted: () {
                game.overlays.remove(GameOverOverlay.name);
                game.startGame();
              },
            );
          },
          MainMenuOverlay.name: (context, MyFlameGame game) {
            return MainMenuOverlay(
              onGameStarted: () {
                game.overlays.remove(MainMenuOverlay.name); // Hide menu
                game.startGame();
              },
            );
          },
          WinOverlay.name: (context, MyFlameGame game) {
            return WinOverlay(
              onRestart: () {
                game.startGame();
                game.overlays.remove(WinOverlay.name);
              },
            );
          },
          WaveOverlay.name: (context, MyFlameGame game) {
            return WaveOverlay(waveNumber: game.currentWave, screenHeight: game.size.y,);
          }
        },
        initialActiveOverlays: const [MainMenuOverlay.name],
      ),
    ),
  );
}

class MyFlameGame extends FlameGame {
  // int towerHealth = 10; // ✅ Tower starts with 10 HP
  int coins = 0; // ✅ Start with 0 coins
  // bool isGameOver = false;
  // bool gameStarted = false;
  late Timer enemySpawnTimer;
  final Random random = Random();
  // int currentWave = 0;
  // int maxWaves = 2; // 🎯 Win after 10 waves
  String waveText = "Wave: 0 / 2";
  int currentWave = 1; // Starting with wave 1
  int enemyCountInCurrentWave = 0;
  final int maxEnemyPerWave = 5;
  final int maxWaves = 2; // For example, win after 10 waves (or adjust as needed)
  bool startWave = true;
  bool isAllEnemySpawned = false;
  int totalEnemiesSpawned = 0;
  int totalEnemiesKilled = 0;

  Timer? nextWaveTimer;

  late Tower tower;

  @override
  Future<void> onLoad() async {
    tower = Tower(size);

    add(Sky()); // Add the blue sky first
    add(Ground()); // Add the green ground on top of the sky
    add(Dirt(width: size.x, height: size.y)); // Brown dirt
    add(tower); // Add the tower on top of the ground

    // init spawner
    enemySpawnTimer =
        Timer(2, onTick: spawnEnemy, repeat: true); // Spawn every 2s
    pauseEngine();
  }

  void startGame() {
    print("Game started!");
    resumeEngine(); // Start game logic
    resetGameStats();
    startEnemyWaves();
    add(HUD());
  }

  void startEnemyWaves() {
    enemySpawnTimer.start();
  }

  void spawnEnemy() {
    // if (!gameStarted || isGameOver) return;

    // If we've already spawned all waves, do nothing
    if (currentWave > maxWaves) return;

    double randomYOffset = 280 + random.nextDouble() * 10;
    add(Enemy(size, yOffset: randomYOffset));
    // Increase the enemy count in the current wave
    enemyCountInCurrentWave++;

    totalEnemiesSpawned++;

    // If we've deployed 10 enemies in the current wave, increment the wave counter
    if (enemyCountInCurrentWave >= maxEnemyPerWave) {
      // currentWave++;
      // enemyCountInCurrentWave = 0;
      // print("Wave increased to $currentWave");

      // Optionally, you can add a delay or change enemy parameters here for the next wave.

      enemySpawnTimer.stop();
      startWave = false;
      print('Start wave: $startWave');

      if (currentWave == maxWaves) {
        isAllEnemySpawned = true;
        print("All waves completed!");
      }
    }

    // Stop the enemy spawn timer if we've reached max waves
    // if (currentWave >= maxWaves) {
    // }
  }

  void addCoins(int amount) {
    coins += amount;
    print("Coins: $coins");
  }

  void reduceTowerHealth() {
    tower.reduceTowerHealth();

    // if (tower.health <= 0 && !isGameOver) {
    if (tower.health <= 0) {
      // isGameOver = true;
      pauseEngine(); // 🔹 Stop the game
      showGameOverDialog();
    }
  }

  void upgradeTower() {
    if (coins >= 5) {
      coins -= 5;
      // towerHealth += 5;
      tower.upgradeTower();
      // print("Tower upgraded! New HP: $towerHealth");
    } else {
      print("Not enough coins!");
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    enemySpawnTimer.update(dt); // Make sure the timer works
    nextWaveTimer?.update(dt);

    final waveCleared = !startWave &&
        children.whereType<Enemy>().isEmpty &&
        enemyCountInCurrentWave >= maxEnemyPerWave &&
        currentWave < maxWaves;

    // print('waveCleared: $waveCleared');
    // Check if current wave is cleared and prepare for next wave
    if (waveCleared) {
      startWave = true;
      // Prepare for next wave:
      currentWave++;
      enemyCountInCurrentWave = 0;

      // Show overlay to notify wave started
      overlays.add(WaveOverlay.name);

      // Wait 1 second, then remove overlay and start next wave
      nextWaveTimer = Timer(1, onTick: () {
        overlays.remove(WaveOverlay.name);
        startWave = false;

        // Restart enemy spawn timer for next wave
        enemySpawnTimer.start();
      });
      nextWaveTimer?.start();
    }

    // Check win condition:
    // If all waves have been spawned and there are no enemy instances left

    if (isAllEnemySpawned &&
        children.whereType<Enemy>().isEmpty &&
        totalEnemiesKilled == totalEnemiesSpawned && totalEnemiesSpawned != 0) {
      // if (!isGameOver) {
      //   isGameOver = true;
      //   showWinDialog();
      // }
      pauseEngine();
      showWinDialog();
    }
  }

  void showGameOverDialog() {
    overlays.add(GameOverOverlay.name); // 🔹 Show Flutter overlay
  }

  void showWinDialog() {
    // isGameOver = true;
    overlays.add(WinOverlay.name); // 🎉 Show win screen
  }

  void resetGameStats() {
    // 🔹 Remove all enemies
    children
        .whereType<Enemy>()
        .toList()
        .forEach((enemy) => enemy.removeFromParent());

    coins = 0;
    currentWave = 1;
    enemyCountInCurrentWave = 0;
    startWave = true;
    isAllEnemySpawned = false;
    totalEnemiesSpawned = 0;
    totalEnemiesKilled = 0;
    tower.resetTowerStats();
    // isGameOver = false;
    // gameStarted = true;
  }
}

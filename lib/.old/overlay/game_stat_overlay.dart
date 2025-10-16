import 'package:flame_basic_game/.old/data/game_stats_model.dart';
import 'package:flame_basic_game/.old/my_game.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameStatOverlay extends StatelessWidget {
  static const name = 'GameStatOverlay';
  final double screenHeight;
  final MyGame gameRef;
  const GameStatOverlay(
      {super.key, required this.screenHeight, required this.gameRef});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<GameStatsModel?>(
        valueListenable: gameRef.gameStatsNotifier,
        builder: (context, gameStats, child) {
          return Column(
            children: [
              SizedBox(
                height: screenHeight / 2,
              ),
              // const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionTitle(title: "Game"),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            title: "Wave",
                            value:
                                "${gameStats?.currentWave}/${gameStats?.maxWaves}",
                            backgroundColor:
                                Colors.blueGrey[200] ?? Colors.blueGrey,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            title: "Coins",
                            value: "${gameStats?.coins}",
                            backgroundColor: Colors.amber,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    _buildSectionTitleWithAction(
                      title: "Tower",
                      enableActionBtn: (gameStats?.coins ?? 0) >= 3 ,
                      onActionClicked: () {
                        // gameRef.upgradeTower();
                      },
                    ),
                    const SizedBox(height: 8),
                    Row(children: [
                      Expanded(
                        child: _buildStatCard(
                          title: "Health",
                          value:
                              "${gameStats?.towerHealth.toInt()} / ${gameStats?.towerMaxHealth.toInt()}",
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildStatCard(
                          title: "Attack",
                          value: "${gameStats?.towerAttack.toInt()}",
                        ),
                      ),
                    ]),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          );
        });
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    Color backgroundColor = Colors.white,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
      ),
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Text(
        "$title: $value",
        style: GoogleFonts.pirataOne(fontSize: 18, color: Colors.brown[900]),
      ),
    );
  }

  Widget _buildSectionTitle({required String title}) {
    return Text(
      title,
      style: GoogleFonts.pirataOne(fontSize: 24, color: Colors.white),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildSectionTitleWithAction({
    required String title,
    required VoidCallback onActionClicked,
    bool enableActionBtn = true,
  }) {
    return Row(
      children: [
        _buildSectionTitle(title: title),
        const SizedBox(width: 16),
        FilledButton(
          onPressed: enableActionBtn ? onActionClicked : null,
           style: ButtonStyle(
    backgroundColor: WidgetStateProperty.resolveWith<Color>(
      (Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) {
          return Colors.blueGrey[100] ?? Colors.blueGrey; // Background when disabled
        }
        return Colors.amber; // Background when enabled
      },
    ),
    foregroundColor: WidgetStateProperty.resolveWith<Color>(
      (Set<WidgetState> states) {
        if (states.contains(WidgetState.disabled)) {
          return Colors.blueGrey; // Text color when disabled
        }
        return Colors.white; // Text color when enabled
      },
    ),
  ),
          child: Text(
            "Upgrade",
            style: GoogleFonts.pirataOne(),
          ),
        )
      ],
    );
  }
}

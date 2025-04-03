class GameStatsModel {
  final int coins;
  final double towerAttack;
  final double towerHealth;
  final double towerMaxHealth;
  final int currentWave;
  final int maxWaves;

  GameStatsModel({
    required this.coins,
    required this.towerAttack,
    required this.towerHealth,
    required this.towerMaxHealth,
    required this.currentWave,
    required this.maxWaves,
  });

  GameStatsModel copyWith({
    int? coins,
    double? towerAttack,
    double? towerHealth,
    double? towerMaxHealth,
    int? currentWave,
    int? maxWaves,
  }) {
    return GameStatsModel(
      coins: coins ?? this.coins,
      towerAttack: towerAttack ?? this.towerAttack,
      towerHealth: towerHealth ?? this.towerHealth,
      towerMaxHealth: towerMaxHealth ?? this.towerMaxHealth,
      currentWave: currentWave ?? this.currentWave,
      maxWaves: maxWaves ?? this.maxWaves,
    );
  }
}

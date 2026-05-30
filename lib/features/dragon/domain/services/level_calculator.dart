import 'dart:math';

class LevelCalculator {
  /// level = floor(sqrt(xp / 100)) + 1
  static int calculateLevel(int xp) {
    return (sqrt(xp / 100)).floor() + 1;
  }

  /// Map level to specific evolution stages
  static int calculateStage(int level) {
    if (level >= 1 && level <= 3) return 1;
    if (level >= 4 && level <= 6) return 2;
    if (level >= 7 && level <= 10) return 3;
    if (level >= 11 && level <= 15) return 4;
    return 5; // Level 16+
  }
}

import '../entities/dragon.dart';
import 'level_calculator.dart';

class XpService {
  static const int xpPerMessage = 10;

  /// Takes the current dragon, adds standard XP per message,
  /// and recalculates level and stage instantly.
  Dragon addMessageXp(Dragon currentDragon) {
    final newXp = currentDragon.currentXp + xpPerMessage;
    final newLevel = LevelCalculator.calculateLevel(newXp);
    final newStage = LevelCalculator.calculateStage(newLevel);

    return currentDragon.copyWith(
      currentXp: newXp,
      level: newLevel,
      stage: newStage,
    );
  }
}

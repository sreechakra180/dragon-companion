class EvolutionManagerService {
  /// Returns the local asset path based on the Dragon's current stage.
  /// Stage bounds are inherently checked and capped between 1 and 5.
  static String getAssetPathForStage(int stage) {
    int clampedStage = stage;
    if (clampedStage < 1) clampedStage = 1;
    if (clampedStage > 5) clampedStage = 5;
    
    return 'assets/dragon_stages/stage$clampedStage.png';
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/dragon.dart';
import '../../domain/services/xp_service.dart';
import '../../data/datasources/dragon_local_datasource.dart';
import '../../data/models/dragon_model.dart';

final xpServiceProvider = Provider<XpService>((ref) {
  return XpService();
});

final dragonLocalDataSourceProvider = Provider<DragonLocalDataSource>((ref) {
  return DragonLocalDataSource();
});

class DragonStateUpdater extends StateNotifier<Dragon> {
  final XpService _xpService;
  final DragonLocalDataSource _localDataSource;

  DragonStateUpdater(this._xpService, this._localDataSource) : super(const Dragon()) {
    _loadInitialState();
  }

  void _loadInitialState() {
    final savedDragon = _localDataSource.getDragon();
    if (savedDragon != null) {
      state = Dragon(
        currentXp: savedDragon.currentXp,
        level: savedDragon.level,
        stage: savedDragon.stage,
      );
    } else {
      // Save initial state if none exists
      _saveState(state);
    }
  }

  void handleMessageSent() {
    final newState = _xpService.addMessageXp(state);
    state = newState;
    _saveState(newState);
  }

  void _saveState(Dragon dragon) {
    final model = DragonModel(
      currentXp: dragon.currentXp,
      level: dragon.level,
      stage: dragon.stage,
    );
    _localDataSource.saveDragon(model);
  }
}

final dragonStateProvider = StateNotifierProvider<DragonStateUpdater, Dragon>((ref) {
  final xpService = ref.read(xpServiceProvider);
  final localDataSource = ref.read(dragonLocalDataSourceProvider);
  return DragonStateUpdater(xpService, localDataSource);
});

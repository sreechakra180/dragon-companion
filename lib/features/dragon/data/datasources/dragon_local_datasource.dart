import 'package:hive/hive.dart';
import '../models/dragon_model.dart';
import '../../../../core/constants/app_constants.dart';

class DragonLocalDataSource {
  final Box<DragonModel> _box = Hive.box<DragonModel>(AppConstants.dragonBox);

  Future<void> saveDragon(DragonModel dragon) async {
    await _box.put('current_dragon', dragon);
  }

  DragonModel? getDragon() {
    return _box.get('current_dragon');
  }
}

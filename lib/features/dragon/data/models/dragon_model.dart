import 'package:hive/hive.dart';

part 'dragon_model.g.dart';

@HiveType(typeId: 0)
class DragonModel extends HiveObject {
  @HiveField(0)
  int currentXp;

  @HiveField(1)
  int level;

  @HiveField(2)
  int stage;

  DragonModel({
    required this.currentXp,
    required this.level,
    required this.stage,
  });
}

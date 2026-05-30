import 'package:hive_flutter/hive_flutter.dart';
import '../../features/dragon/data/models/dragon_model.dart';
import '../../features/chat/data/models/message_model.dart';
import '../constants/app_constants.dart';

class HiveSetup {
  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register Adapters
    Hive.registerAdapter(DragonModelAdapter());
    Hive.registerAdapter(MessageModelAdapter());

    // Open Boxes
    await Hive.openBox<DragonModel>(AppConstants.dragonBox);
    await Hive.openBox<MessageModel>(AppConstants.chatHistoryBox);
  }
}

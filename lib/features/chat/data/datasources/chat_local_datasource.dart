import 'package:hive/hive.dart';
import '../models/message_model.dart';
import '../../../../core/constants/app_constants.dart';

class ChatLocalDataSource {
  final Box<MessageModel> _box = Hive.box<MessageModel>(AppConstants.chatHistoryBox);

  Future<void> saveMessage(MessageModel message) async {
    await _box.add(message);
  }

  List<MessageModel> getChatHistory() {
    return _box.values.toList();
  }
}

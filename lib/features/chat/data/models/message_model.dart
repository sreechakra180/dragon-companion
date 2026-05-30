import 'package:hive/hive.dart';

part 'message_model.g.dart';

@HiveType(typeId: 1)
class MessageModel extends HiveObject {
  @HiveField(0)
  String text;

  @HiveField(1)
  bool isUser;

  MessageModel({
    required this.text,
    required this.isUser,
  });
}

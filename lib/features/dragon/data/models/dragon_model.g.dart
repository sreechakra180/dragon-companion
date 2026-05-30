// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dragon_model.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class DragonModelAdapter extends TypeAdapter<DragonModel> {
  @override
  final int typeId = 0;

  @override
  DragonModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return DragonModel(
      currentXp: fields[0] as int,
      level: fields[1] as int,
      stage: fields[2] as int,
    );
  }

  @override
  void write(BinaryWriter writer, DragonModel obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.currentXp)
      ..writeByte(1)
      ..write(obj.level)
      ..writeByte(2)
      ..write(obj.stage);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DragonModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

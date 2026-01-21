// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quarter_goal.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class QuarterGoalAdapter extends TypeAdapter<QuarterGoal> {
  @override
  final int typeId = 3;

  @override
  QuarterGoal read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return QuarterGoal(
      id: fields[0] as String,
      title: fields[1] as String,
      tasks: (fields[2] as List).cast<WeeklyTask>(),
    );
  }

  @override
  void write(BinaryWriter writer, QuarterGoal obj) {
    writer
      ..writeByte(3)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.tasks);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is QuarterGoalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
